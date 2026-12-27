#!/usr/bin/env bash
# Copy this keyboard's layout from the central keymap repo, https://github.com/vergilcw/keymap.
# If that repo can't be reached, the copy already in this repo is used and a warning is printed.
# Set KEYMAP_REF to use another branch, or KEYMAP_DIR to use a local checkout.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

file=dist/crosses36/crosses.keymap
target=config/crosses.keymap

if [ -z "${KEYMAP_DIR:-}" ]; then
  KEYMAP_DIR=$(mktemp -d)
  trap 'rm -rf "$KEYMAP_DIR"' EXIT
  if ! GIT_TERMINAL_PROMPT=0 git clone --quiet --depth 1 --branch "${KEYMAP_REF:-main}" \
    https://github.com/vergilcw/keymap "$KEYMAP_DIR"; then
    echo "::warning::Could not read vergilcw/keymap; building with the layout already in this repo." >&2
    exit 0
  fi
fi

if cmp -s "$KEYMAP_DIR/$file" "$target"; then
  echo "$target already matches the central keymap"
else
  cp "$KEYMAP_DIR/$file" "$target"
  echo "$target updated from the central keymap"
fi
