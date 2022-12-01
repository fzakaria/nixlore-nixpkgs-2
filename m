From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] Plasma Mobile Gear: 22.09 -> 22.11
Date: Thu, 01 Dec 2022 03:32:21 +0000
Message-ID: <203865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203865
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

 - https://plasma-mobile.org/2022/11/30/plasma-mobile-gear-22-11/

Other than the update, this also includes some fixes for Plasma Tube.

I guess no one used it, since while yes it listed videos, it wouldn't play. I will note that it still seems broken. While videos now play, the controls don't work. I'm open to suggestions about ways to figure out why this is failing.

Note that this does not include shell changes. These will come with the next Plasma shell updates. *Plasma 5.27 will be released on February 9th, 2023*

###### Things tested

 - [x] alligator
 - [x] angelfish
 - [x] audiotube
 - [x] calindoi
 - [x] kalk
 - [x] kasts
 - [x] kclock
 - [x] keysmith
 - [x] koko
 - [x] krecorder
 - [x] kweather
 - [x] neochat
 - [x] plasma-dialer (without dialing)
 - [x] plasma-phonebook
 - [x] plasma-settings
 - [x] plasmatube (see preceding remarks)
 - [x] spacebar (without sending an SMS)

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
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/203865
base-commit: 0b23f22d473831279b74a52aced1cbed712c18c3
