From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_nvidia=5Fx11:_390.147_=E2=86=92_390.151,_470.103.01?= =?utf-8?q?_=E2=86=92_470.129.06,_510.68.02_=E2=86=92_515.48.07?=
Date: Sat, 21 May 2022 10:09:11 +0000
Message-ID: <173859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173859
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

[Linux, Solaris, and FreeBSD driver 390.151 [legacy for GF1xx “Fermi” GPUs]](https://forums.developer.nvidia.com/t/linux-solaris-and-freebsd-driver-390-151-legacy-for-gf1xx-fermi-gpus/214591)
[Linux, Solaris, and FreeBSD driver 470.129.06 [legacy for GKxxx “Kepler” GPUs]](https://forums.developer.nvidia.com/t/linux-solaris-and-freebsd-driver-470-129-06-legacy-for-gkxxx-kepler-gpus/214590)
[~Linux, Solaris, and FreeBSD driver 510.73.05 [production branch release]~](https://forums.developer.nvidia.com/t/linux-solaris-and-freebsd-driver-510-73-05-production-branch-release/214589)
[Linux, Solaris, and FreeBSD driver 515.48.07 [production branch release] ](https://forums.developer.nvidia.com/t/linux-solaris-and-freebsd-driver-515-48-07-production-branch-release/216112)
[Linux, Solaris, and FreeBSD driver 515.43.04 [beta]](https://forums.developer.nvidia.com/t/linux-solaris-and-freebsd-driver-515-43-04-beta/214143)

Primarily appears to be updates to fix kernel 5.17 compatibility for all supported branches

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/173859
base-commit: 0fce602773c28f5e9532c1dde588304fc630c0a9
