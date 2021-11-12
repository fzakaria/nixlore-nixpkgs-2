From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] python3Packages.qiskit: 0.26.2 -> 0.32.0
Date: Fri, 12 Nov 2021 03:51:36 +0000
Message-ID: <145580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145580
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- python3Packages.qiskit-terra: 0.17.4 -> 0.18.3
- python3Packages.qiskit-aer: 0.8.2 -> 0.9.1
- python3Packages.qiskit-aqua: 0.9.1 -> 0.9.5
- python3Packages.qiskit-ibmq-provider: 0.13.1 -> 0.18.0
- python3Packages.tweedledum: 1.0.0 -> 1.1.1
- python3Packages.qiskit-finance: init at 0.2.1
- python3Packages.qiskit-optimization: init at 0.2.3
- python3Packages.qiskit-machine-learning: init at 0.2.1
- python3Packages.qiskit-nature: init at 0.2.2
- python3Packages.qiskit: 0.26.2 -> 0.32.0

###### Motivation for this change
Consolidate several updates to ``qiskit``, and update/init sub-packages.

ZHF: #144627

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/145580
base-commit: 75c771c0edc2fba327e8a8936b3b97525ed301ed
