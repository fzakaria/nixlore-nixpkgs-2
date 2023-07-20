From: "Spiker985" <Spiker985@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pulsar: 1.104.0 -> 1.107.1
Date: Thu, 20 Jul 2023 20:32:20 +0000
Message-ID: <244568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244568
X-GitHub-Login: Spiker985
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hopefully a version bump is all that is required, as no external dependencies should have updated

###### Description of changes

For minor changes in 1.107.1, please see https://github.com/pulsar-edit/pulsar/releases/tag/v1.107.1
For major changes in 1.107, please see https://github.com/pulsar-edit/pulsar/releases/tag/v1.107.0

For major changes in 1.106, https://github.com/pulsar-edit/pulsar/releases/tag/v1.106
For major changes in 1.105, https://github.com/pulsar-edit/pulsar/releases/tag/v1.105

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

I believe this (mostly) fits the contribution guide, however, please let me know if that is not the case.

I personally do not (yet) have a copy of NixOS to test these changes. Current maintainer, @COLAMAroro, would you mind testing these changes? I can update the PR of the description with additional "things done", if something else is required.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/244568
base-commit: 08700de174bc6235043cb4263b643b721d936bdb
