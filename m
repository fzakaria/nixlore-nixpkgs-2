From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] WIP gargoyle: 2019.1.1 -> 2023.1
Date: Mon, 27 Feb 2023 06:11:49 +0000
Message-ID: <218565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218565
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #218557

## Todo

- [ ] clean up expression. I just got it to build/run and stopped.
- [ ] Make it build on darwin. I don't currently have a darwin dev env so maybe someone else wants to have a go?

## Changes

Changelog: https://github.com/garglk/garglk/releases

- jam -> cmake
- SDL1 -> SDL2
- gtk2 -> QT6

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested basic functionality under linux/wayland


CC @orivej

---
GitHub: https://github.com/NixOS/nixpkgs/pull/218565
base-commit: 542eb0d8d01189dbfeadba89c9224076bcb6b38b
