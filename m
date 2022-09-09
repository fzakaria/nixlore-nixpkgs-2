From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] kernel: 2022-09-09 updates
Date: Fri, 09 Sep 2022 18:59:53 +0000
Message-ID: <190539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190539
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- linux: 4.14.291 -> 4.14.292
- linux: 4.19.256 -> 4.19.257
- linux: 4.9.326 -> 4.9.327
- linux: 5.10.140 -> 5.10.142
- linux: 5.15.64 -> 5.15.67
- linux: 5.19.6 -> 5.19.8
- linux: 5.4.211 -> 5.4.212
- linux-rt_5_10: 5.10.131-rt72 -> 5.10.140-rt73
- linux_latest-libre: 18885 -> 18904
- linux/hardened/patches/4.14: 4.14.291-hardened1 -> 4.14.292-hardened1
- linux/hardened/patches/4.19: 4.19.256-hardened1 -> 4.19.257-hardened1
- linux/hardened/patches/5.10: 5.10.140-hardened1 -> 5.10.142-hardened1
- linux/hardened/patches/5.15: 5.15.64-hardened1 -> 5.15.67-hardened1
- linux/hardened/patches/5.19: 5.19.6-hardened1 -> 5.19.8-hardened1
- linux/hardened/patches/5.4: 5.4.211-hardened1 -> 5.4.212-hardened1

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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/190539
base-commit: 19e2aba59eb7aad23eb35d08caa7f9958427d27d
