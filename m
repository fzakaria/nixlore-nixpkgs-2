From: "Dessix" <Dessix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] poetry: 1.4.2 -> 1.5.1
Date: Tue, 04 Jul 2023 10:37:52 +0000
Message-ID: <241458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241458
X-GitHub-Login: Dessix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

poetry: 1.4.2 -> 1.5.1

Dropped support for python-plugin-up which has not been updated past poetry 1.4.2 after 1.5.x's significant change from tomlkit to tomli.

Based largely upon work from the hence-abandoned [PR #233393](https://github.com/NixOS/nixpkgs/pull/233393).

Diff: https://github.com/python-poetry/poetry/compare/refs/tags/1.4.2...1.5.1

Changelogs:
1.4.2 -> 1.5.0: [python-poetry/poetry@refs/tags/1.5.0/CHANGELOG.md](https://github.com/python-poetry/poetry/blob/refs/tags/1.5.0/CHANGELOG.md?rgh-link-date=2023-07-04T10%3A34%3A42Z)
1.5.0 -> 1.5.1: [python-poetry/poetry@refs/tags/1.5.1/CHANGELOG.md](https://github.com/python-poetry/poetry/blob/refs/tags/1.5.1/CHANGELOG.md?rgh-link-date=2023-07-04T10%3A34%3A42Z)

Dropped support for [poetry-plugin-up](https://github.com/MousaZeidBaker/poetry-plugin-up/) as it has not been updated for compatibility with Poetry's new core and is apparently not taking pull requests at the moment.

###### Description of changes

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/241458
base-commit: 124f53d41856ddf0e73f48ba7ab96e83157957ab
