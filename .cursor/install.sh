#!/usr/bin/env bash
# Install Node 12 and project dependencies.
# sqlite3@4.x has no Node 22 prebuilds; Node 12 matches this package's toolchain.
set -e

export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"
if [ ! -s "$NVM_DIR/nvm.sh" ]; then
  echo "nvm not found at $NVM_DIR/nvm.sh" >&2
  exit 1
fi

# nvm uses unset variables; do not enable nounset around it.
# shellcheck disable=SC1091
. "$NVM_DIR/nvm.sh"

nvm install 12.22.12
nvm alias default 12.22.12
nvm use 12.22.12

if ! command -v yarn >/dev/null 2>&1; then
  npm install -g yarn@1.22.22
fi

yarn install
