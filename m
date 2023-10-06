From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gtkcord4: 0.0.12 -> 0.0.16-1
Date: Fri, 06 Oct 2023 15:02:23 +0000
Message-ID: <259394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259394
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

New upstream releases:
- https://github.com/diamondburned/gtkcord4/releases/tag/v0.0.13 [`v0.0.12...v0.0.13`](https://github.com/diamondburned/gtkcord4/compare/v0.0.12...v0.0.13)
- https://github.com/diamondburned/gtkcord4/releases/tag/v0.0.14 [`v0.0.13...v0.0.14`](https://github.com/diamondburned/gtkcord4/compare/v0.0.13...v0.0.14)
- https://github.com/diamondburned/gtkcord4/releases/tag/v0.0.15 [`v0.0.14...v0.0.15`](https://github.com/diamondburned/gtkcord4/compare/v0.0.14...v0.0.15)
- https://github.com/diamondburned/gtkcord4/releases/tag/v0.0.15-1 [`v0.0.15...v0.0.15-1`](https://github.com/diamondburned/gtkcord4/compare/v0.0.15...v0.0.15-1)
- https://github.com/diamondburned/gtkcord4/releases/tag/v0.0.16 [`v0.0.15-1...v0.0.16`](https://github.com/diamondburned/gtkcord4/compare/v0.0.15-1...v0.0.16)
- https://github.com/diamondburned/gtkcord4/releases/tag/v0.0.16-1 [`v0.0.16...v0.0.16-1`](https://github.com/diamondburned/gtkcord4/compare/v0.0.16...v0.0.16-1)

AppID has been renamed: https://github.com/diamondburned/gtkcord4/issues/156

## Things done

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
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/259394
base-commit: 041fc072afbf269160ac10456f31ec3eacedcd0d
