From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] [22.11] containerd: 1.6.10 -> 1.6.18
Date: Sat, 25 Feb 2023 10:08:34 +0000
Message-ID: <218200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218200
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Fixes CVE-2022-23471, CVE-2023-25153 and CVE-2023-25173.

https://github.com/containerd/containerd/releases/tag/v1.6.18
https://github.com/containerd/containerd/releases/tag/v1.6.17
https://github.com/containerd/containerd/releases/tag/v1.6.16
https://github.com/containerd/containerd/releases/tag/v1.6.15
https://github.com/containerd/containerd/releases/tag/v1.6.14
https://github.com/containerd/containerd/releases/tag/v1.6.13
https://github.com/containerd/containerd/releases/tag/v1.6.12
https://github.com/containerd/containerd/releases/tag/v1.6.11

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Result of `nixpkgs-review pr 218200` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built:

- charliecloud
- containerd
- docker
- docker-gc
- flintlock
- fn-cli
- ignite
- nvidia-docker
- out-of-tree
- pipework
- python310Packages.jupyter-repo2docker
- python39Packages.jupyter-repo2docker

---
GitHub: https://github.com/NixOS/nixpkgs/pull/218200
base-commit: 218c4c9970d68647d89e63de8cb0d5f6f48c82a4
