From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python310Packages.clevercsv: 0.8.1 -> 0.8.2
Date: Fri, 29 Sep 2023 23:57:10 +0000
Message-ID: <258119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258119
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/alan-turing-institute/CleverCSV/blob/refs/tags/v0.8.2/CHANGELOG.md

  8 packages failed to build:

- python310Packages.qcodes
- python310Packages.qcodes-contrib-drivers
- python310Packages.qcodes-contrib-drivers.dist
- python310Packages.qcodes-loop
- python310Packages.qcodes-loop.dist
- python310Packages.qcodes.dist
- python311Packages.qcodes-contrib-drivers
- python311Packages.qcodes-contrib-drivers.dist

  80 packages built:

- ansible (python310Packages.ansible-core)
- ansible-later
- ansible-later.dist
- ansible-lint
- ansible-lint.dist
- ansible.dist (python310Packages.ansible-core.dist)
- ansible_2_13
- ansible_2_13.dist
- ansible_2_14
- ansible_2_14.dist
- appdaemon
- appdaemon.dist
- clevercsv (python310Packages.clevercsv)
- clevercsv.dist (python310Packages.clevercsv.dist)
- deepdiff (python310Packages.deepdiff)
- deepdiff.dist (python310Packages.deepdiff.dist)
- home-assistant-component-tests.apple_tv
- home-assistant-component-tests.litterrobot
- kargo
- kargo.dist
- molecule (python310Packages.molecule)
- molecule.dist (python310Packages.molecule.dist)
- python310Packages.ansible
- python310Packages.ansible-compat
- python310Packages.ansible-compat.dist
- python310Packages.ansible-kernel
- python310Packages.ansible-kernel.dist
- python310Packages.ansible-runner
- python310Packages.ansible-runner.dist
- python310Packages.ansible-vault-rw
- python310Packages.ansible-vault-rw.dist
- python310Packages.ansible.dist
- python310Packages.atsim_potentials
- python310Packages.atsim_potentials.dist
- python310Packages.pyatv
- python310Packages.pyatv.dist
- python310Packages.pylitterbot
- python310Packages.pylitterbot.dist
- python310Packages.pytest-ansible
- python310Packages.pytest-ansible.dist
- python310Packages.pytest-testinfra
- python310Packages.pytest-testinfra.dist
- ttp (python310Packages.ttp)
- ttp.dist (python310Packages.ttp.dist)
- python311Packages.ansible
- python311Packages.ansible-compat
- python311Packages.ansible-compat.dist
- python311Packages.ansible-core
- python311Packages.ansible-core.dist
- python311Packages.ansible-kernel
- python311Packages.ansible-kernel.dist
- python311Packages.ansible-runner
- python311Packages.ansible-runner.dist
- python311Packages.ansible-vault-rw
- python311Packages.ansible-vault-rw.dist
- python311Packages.ansible.dist
- python311Packages.atsim_potentials
- python311Packages.atsim_potentials.dist
- python311Packages.clevercsv
- python311Packages.clevercsv.dist
- python311Packages.deepdiff
- python311Packages.deepdiff.dist
- python311Packages.molecule
- python311Packages.molecule.dist
- python311Packages.pyatv
- python311Packages.pyatv.dist
- python311Packages.pylitterbot
- python311Packages.pylitterbot.dist
- python311Packages.pytest-ansible
- python311Packages.pytest-ansible.dist
- python311Packages.pytest-testinfra
- python311Packages.pytest-testinfra.dist
- python311Packages.qcodes
- python311Packages.qcodes-loop
- python311Packages.qcodes-loop.dist
- python311Packages.qcodes.dist
- python311Packages.ttp
- python311Packages.ttp.dist
- sublime-music
- sublime-music.dist

## Description of changes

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/258119
base-commit: ed66c817ab4ec6f086d2ea7cb5770f380a84a5a3
