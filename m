From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] linuxKernel.kernels: updates
Date: Thu, 10 Nov 2022 21:06:36 +0000
Message-ID: <200589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200589
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- linux: 4.14.298 -> 4.14.299
- linux: 4.19.264 -> 4.19.265
- linux: 4.9.332 -> 4.9.333
- linux: 5.10.153 -> 5.10.154
- linux: 5.15.77 -> 5.15.78
- linux: 5.4.223 -> 5.4.224
- linux: 6.0.7 -> 6.0.8
- linux-rt_5_10: 5.10.152-rt75 -> 5.10.153-rt76
- linux-rt_5_4: 5.4.209-rt77 -> 5.4.221-rt79
- linux/hardened/patches/4.14: 4.14.298-hardened1 -> 4.14.299-hardened1
- linux/hardened/patches/4.19: 4.19.264-hardened1 -> 4.19.265-hardened1
- linux/hardened/patches/5.10: 5.10.153-hardened1 -> 5.10.154-hardened1
- linux/hardened/patches/5.15: 5.15.77-hardened1 -> 5.15.78-hardened1
- linux/hardened/patches/5.4: 5.4.223-hardened1 -> 5.4.224-hardened1
- linux/hardened/patches/6.0: 6.0.7-hardened1 -> 6.0.8-hardened1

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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/200589
base-commit: 6cbb6bc3a04abc1ad46783c4c2bc9b12b5166237
