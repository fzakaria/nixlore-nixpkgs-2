From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] python3Packages.qiskit: 0.32.1 -> 0.34.1
Date: Wed, 12 Jan 2022 22:04:32 +0000
Message-ID: <154811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154811
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Updates ``python3Packages.qiskit`` to the latest version. Includes all subpackages, and a few dependencies (``python3Packages.[retworkx, yfinance]``).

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

- python3Packages.yfinance: 0.1.68 -> 0.1.69
- python3Packages.retworkx: 0.9.0 -> 0.10.2
- python3Packages.qiskit-aqua: remove due to deprecation
- python3Packages.qiskit-terra: 0.18.3 -> 0.19.1
- python3Packages.qiskit-aer: 0.9.1 -> 0.10.2
- python3Packages.qiskit-ignis: 0.6.0 -> 0.7.0
- python3Packages.qiskit-ibmq-provider: 0.18.1 -> 0.18.3
- python3Packages.qiskit-finance: 0.2.1 -> 0.3.0
- python3Packages.qiskit-machine-learning: 0.2.1 -> 0.3.0
- python3Packages.qiskit-nature: 0.2.2 -> 0.3.0
- python3Packages.qiskit-optimization: 0.2.3 -> 0.3.0
- python3Packages.qiskit: 0.32.1 -> 0.34.1

---
GitHub: https://github.com/NixOS/nixpkgs/pull/154811
base-commit: 86a6c0c4aff4e80a83a0e9ea45e3373584a37a7e
