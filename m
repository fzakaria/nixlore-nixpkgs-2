From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] linuxKernel.kernels: update
Date: Tue, 30 May 2023 14:15:00 +0000
Message-ID: <235010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235010
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- linux: 4.14.315 -> 4.14.316
- linux: 4.19.283 -> 4.19.284
- linux: 5.10.180 -> 5.10.181
- linux: 5.15.113 -> 5.15.114
- linux: 5.4.243 -> 5.4.244
- linux: 6.1.30 -> 6.1.31
- linux: 6.3.4 -> 6.3.5
- linux-rt_5_15: 5.15.111-rt63 -> 5.15.113-rt64
- linux_latest-libre: 19299 -> 19308
- linux/hardened/patches/4.14: 4.14.314-hardened1 -> 4.14.315-hardened1
- linux/hardened/patches/4.19: 4.19.282-hardened1 -> 4.19.283-hardened1
- linux/hardened/patches/5.10: 5.10.179-hardened1 -> 5.10.180-hardened1
- linux/hardened/patches/5.15: 5.15.111-hardened1 -> 5.15.112-hardened1
- linux/hardened/patches/5.4: 5.4.242-hardened1 -> 5.4.243-hardened1
- linux/hardened/patches/6.1: 6.1.28-hardened1 -> 6.1.29-hardened1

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
GitHub: https://github.com/NixOS/nixpkgs/pull/235010
base-commit: d960ef5911882d64d3a57358a438597b061f9f42
