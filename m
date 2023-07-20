From: "gmemstr" <gmemstr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] flyctl: update to 0.1.62, disable autoupdate
Date: Thu, 20 Jul 2023 13:40:01 +0000
Message-ID: <244494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244494
X-GitHub-Login: gmemstr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Current version is rather old so there is a decent version bump included.

Release notes:

0.1.62: https://github.com/superfly/flyctl/releases/tag/v0.1.62
0.1.61: https://github.com/superfly/flyctl/releases/tag/v0.1.61
0.1.60: https://github.com/superfly/flyctl/releases/tag/v0.1.60
0.1.59: https://github.com/superfly/flyctl/releases/tag/v0.1.59
0.1.59: https://github.com/superfly/flyctl/releases/tag/v0.1.59
0.1.58: https://github.com/superfly/flyctl/releases/tag/v0.1.58
0.1.58: https://github.com/superfly/flyctl/releases/tag/v0.1.58
0.1.57: https://github.com/superfly/flyctl/releases/tag/v0.1.57
0.1.57-pre-1: https://github.com/superfly/flyctl/releases/tag/v0.1.57-pre-1

Also disabled autoupdate by default, otherwise any invocation of the CLI starts an autoupdate loop.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/244494
base-commit: 77f8c78beac8508a6c7a520c6dcba8f7c9a1ad37
