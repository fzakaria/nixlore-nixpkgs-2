From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] linuxKernel.kernels: update
Date: Thu, 11 May 2023 20:50:57 +0000
Message-ID: <231352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231352
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- linux: 5.15.110 -> 5.15.111
- linux: 6.1.27 -> 6.1.28
- linux: 6.2.14 -> 6.2.15
- linux: 6.3.1 -> 6.3.2
- linux-rt_5_15: 5.15.107-rt62 -> 5.15.111-rt63
- linux-rt_5_4: 5.4.230-rt80 -> 5.4.242-rt81
- linux-rt_6_1: 6.1.19-rt8 -> 6.1.26-rt8
- linux/hardened/patches/4.14: 4.14.313-hardened1 -> 4.14.314-hardened1
- linux/hardened/patches/4.19: 4.19.281-hardened1 -> 4.19.282-hardened1
- linux/hardened/patches/5.10: 5.10.178-hardened1 -> 5.10.179-hardened1
- linux/hardened/patches/5.15: 5.15.108-hardened1 -> 5.15.110-hardened1
- linux/hardened/patches/5.4: 5.4.241-hardened1 -> 5.4.242-hardened1
- linux/hardened/patches/6.1: 6.1.25-hardened1 -> 6.1.27-hardened1

###### Description of changes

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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/231352
base-commit: 0a737c52e6be6d59cdf8701946d2a5cbd1da0f07
