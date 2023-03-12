From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] factorio: various updates (1.1.76 stable, 1.1.77 experimental)
Date: Sun, 12 Mar 2023 13:04:13 +0000
Message-ID: <220827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220827
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

* stable: 1.1.74 -> 1.1.76 (factorio, factorio-headless)
  * https://wiki.factorio.com/Version_history/1.1.0#1.1.75
  * https://wiki.factorio.com/Version_history/1.1.0#1.1.76
* experimental: 1.1.76 -> 1.1.77 (factorio-experimental, factorio-headless-experimental)
  * https://wiki.factorio.com/Version_history/1.1.0#1.1.77
  * *adds support for Wayland*: `SDL_VIDEODRIVER=wayland`
* demo: 1.1.69 -> 1.1.76 (factorio-demo)
  * https://wiki.factorio.com/Version_history/1.1.0#1.1.70
  * https://wiki.factorio.com/Version_history/1.1.0#1.1.71
  * https://wiki.factorio.com/Version_history/1.1.0#1.1.72
  * https://wiki.factorio.com/Version_history/1.1.0#1.1.73
  * https://wiki.factorio.com/Version_history/1.1.0#1.1.74
  * https://wiki.factorio.com/Version_history/1.1.0#1.1.75
  * https://wiki.factorio.com/Version_history/1.1.0#1.1.76

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/220827
base-commit: 9f6bee2880a745a3a6e96ece0d783cf3659e917e
