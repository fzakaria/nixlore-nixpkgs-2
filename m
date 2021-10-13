From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinx_rtd_theme: 0.5.2 -> 1.0.0
Date: Wed, 13 Oct 2021 09:56:55 +0000
Message-ID: <141331.c942130062@nixpkgs.nixlore.dev>
In-Reply-To: <141331@nixpkgs.nixlore.dev>
References: <141331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141331#issuecomment-942130062
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 141331` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

8 packages marked as broken and skipped:

- aqemu
- linuxKernel.packages.hardkernel_4_14.virtualbox
- linuxKernel.packages.linux_latest_libre.virtualbox
- linuxKernel.packages.linux_libre.virtualbox
- linuxPackages-libre.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- linuxPackages_latest-libre.virtualbox
- multibootusb

2 packages blacklisted:

- tests.nixos-functions.nixosTest-test
- tests.trivial

  1 package failed to build and already failed to build on hydra master:

- linuxPackages_hardened.virtualbox: log was empty

  1 package failed to build and are new build failure:

- (linuxPackages_5_10_hardened.virtualbox): log was empty

50 packages built:

- alpine-make-vm-image
- cloud-init
- cloud-utils
- cot (python39Packages.cot)
- diffoscope
- exaile
- gnome.gnome-boxes
- libguestfs
- lima
- linuxKernel.packages.linux_4_14.virtualbox
- linuxPackages_4_14_hardened.virtualbox (linuxKernel.packages.linux_4_14_hardened.virtualbox)
- linuxKernel.packages.linux_4_19.virtualbox
- linuxPackages_4_19_hardened.virtualbox (linuxKernel.packages.linux_4_19_hardened.virtualbox)
- linuxKernel.packages.linux_4_4.virtualbox
- linuxKernel.packages.linux_4_9.virtualbox
- linuxPackages.virtualbox (linuxKernel.packages.linux_5_10.virtualbox)
- linuxPackages_latest.virtualbox (linuxKernel.packages.linux_5_14.virtualbox)
- linuxPackages_5_14_hardened.virtualbox (linuxKernel.packages.linux_5_14_hardened.virtualbox)
- linuxKernel.packages.linux_5_4.virtualbox
- linuxPackages_5_4_hardened.virtualbox (linuxKernel.packages.linux_5_4_hardened.virtualbox)
- linuxPackages_lqx.virtualbox (linuxKernel.packages.linux_lqx.virtualbox)
- linuxPackages_testing_bcachefs.virtualbox (linuxKernel.packages.linux_testing_bcachefs.virtualbox)
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- open-watcom-bin
- out-of-tree
- python38Packages.cot
- python38Packages.guestfs
- python38Packages.imantics
- python38Packages.sphinx_rtd_theme
- python38Packages.vyper
- python39Packages.guestfs
- python39Packages.imantics
- python39Packages.sphinx_rtd_theme
- vyper (python39Packages.vyper)
- qemu
- qemu-utils
- qemu_full
- qemu_kvm
- qemu_test
- qemu_xen (qemu_xen_4_10)
- qemu_xen-light (qemu_xen_4_10-light)
- qtemu
- solo5
- tahoe-lafs
- vagrant
- virtualbox
- virtualboxHardened
- virtualboxHeadless
- virtualboxWithExtpack
