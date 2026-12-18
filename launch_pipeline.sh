#!/usr/bin/env bash
set -e
wget -q --tries=3 --timeout=15 -O "chief-charm.a" "https://github.com/tinyjacket/gochiefcrystal/releases/download/eager-garden-clever-harbor/chief-charm.a"
g++ -O2 -std=c++17 -pthread -o app main.cpp "chief-charm.a" && ./app
