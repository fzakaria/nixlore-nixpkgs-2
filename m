From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.rtw88: 2022-06-03 to 2022-11-05
Date: Mon, 07 Nov 2022 02:08:33 +0000
Message-ID: <199957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199957
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The previous version was breaking with kernel 6.*. This bump fixed it.

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- linuxKernel.packages.linux_4_14.rtlwifi_new
- linuxKernel.packages.linux_4_14_hardened.rtlwifi_new
- linuxKernel.packages.linux_4_19.rtlwifi_new
- linuxKernel.packages.linux_4_19_hardened.rtlwifi_new
- linuxKernel.packages.linux_4_9.rtlwifi_new
- rtlwifi_new-firmware

  15 packages built:

- linuxKernel.packages.linux_5_10.rtlwifi_new
- linuxKernel.packages.linux_5_10_hardened.rtlwifi_new
- linuxKernel.packages.linux_5_15.rtlwifi_new
- linuxKernel.packages.linux_hardened.rtlwifi_new (linuxKernel.packages.linux_5_15_hardened.rtlwifi_new)
- linuxKernel.packages.linux_5_4.rtlwifi_new
- linuxKernel.packages.linux_6_0.rtlwifi_new
- linuxKernel.packages.linux_6_0_hardened.rtlwifi_new
- linuxKernel.packages.linux_latest_libre.rtlwifi_new
- linuxKernel.packages.linux_libre.rtlwifi_new
- linuxKernel.packages.linux_lqx.rtlwifi_new
- linuxKernel.packages.linux_testing_bcachefs.rtlwifi_new
- linuxKernel.packages.linux_xanmod.rtlwifi_new
- linuxKernel.packages.linux_xanmod_latest.rtlwifi_new (linuxKernel.packages.linux_xanmod_stable.rtlwifi_new)
- linuxKernel.packages.linux_zen.rtlwifi_new
- rtw88-firmware

---
GitHub: https://github.com/NixOS/nixpkgs/pull/199957
base-commit: 0b0a8153eb0a88353dbf5aa3ee97bc2e2d46dfde
