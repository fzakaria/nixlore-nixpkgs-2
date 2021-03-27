From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: set localstatedir
Date: Sat, 27 Mar 2021 01:43:31 +0000
Message-ID: <117717.c808617992@nixpkgs.nixlore.dev>
In-Reply-To: <117717@nixpkgs.nixlore.dev>
References: <117717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117717#issuecomment-808617992
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 117717` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

6 packages marked as broken and skipped:

- aqemu
- linuxPackages-libre.virtualbox
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- linuxPackages_latest-libre.virtualbox
- multibootusb

1 package blacklisted:

- tests.nixos-functions.nixosTest-test

  36 packages failed to build and already failed to build on hydra master:

- alpine-make-vm-image: log was empty
- cloud-init: log was empty
- cloud-utils: log was empty
- cot: log was empty
- libguestfs: log was empty
- linuxPackages.virtualbox: log was empty
- linuxPackages_4_14.virtualbox: log was empty
- linuxPackages_4_19.virtualbox: log was empty
- linuxPackages_4_4.virtualbox: log was empty
- linuxPackages_4_9.virtualbox: log was empty
- linuxPackages_5_10.virtualbox: log was empty
- linuxPackages_5_11.virtualbox: log was empty
- linuxPackages_hardened.virtualbox: log was empty
- linuxPackages_latest_hardened.virtualbox: log was empty
- linuxPackages_latest_xen_dom0.virtualbox: log was empty
- linuxPackages_latest_xen_dom0_hardened.virtualbox: log was empty
- linuxPackages_lqx.virtualbox: log was empty
- linuxPackages_testing_bcachefs.virtualbox: log was empty
- linuxPackages_xen_dom0.virtualbox: log was empty
- linuxPackages_xen_dom0_hardened.virtualbox: log was empty
- linuxPackages_zen.virtualbox: log was empty
- open-watcom-bin: log was empty
- out-of-tree: log was empty
- python38Packages.guestfs: log was empty
- python39Packages.cot: log was empty
- python39Packages.guestfs: log was empty
- qemu: plain log <https://termbin.com/bgq0>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/5c80a0ec79836de1b4c3a2334ac2b236/raw/index.html>
- qemu-utils: log was empty
- qemu_xen: log was empty
- qemu_xen-light: log was empty
- qtemu: log was empty
- solo5: log was empty
- vagrant: log was empty
- virtualbox: log was empty
- virtualboxHardened: log was empty
- virtualboxHeadless: log was empty

  8 packages failed to build and are new build failures:

- (python38Packages.cot): log was empty
- (linuxPackages_5_4.virtualbox): log was empty
- (linuxPackages_latest.virtualbox): log was empty
- qemu_kvm: log was empty
- qemu_test: log was empty
- (qemu_xen_4_10): log was empty
- (qemu_xen_4_10-light): log was empty
- virtualboxWithExtpack: log was empty
