#!/bin/bash

set -e

echo "Setting up development environment..."

DIRECTORY=$(cd $(dirname $0);pwd)

sudo apt update
sudo apt upgrade -y

curl -LsSf https://astral.sh/uv/install.sh | sh

if [ -x "${DIRECTORY}/setup.local.sh" ]; then
    "${DIRECTORY}/setup.local.sh"
fi

echo "Dev container ready!"
