From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: backport 9p-darwin to v6.2.0
Date: Mon, 28 Feb 2022 22:21:02 +0000
Message-ID: <162243.c1054719221@nixpkgs.nixlore.dev>
In-Reply-To: <162243@nixpkgs.nixlore.dev>
References: <162243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162243#issuecomment-1054719221
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 162243` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- aqemu
- linuxKernel.packages.hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- multibootusb
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light

  1 package blacklisted:

- tests.nixos-functions.nixosTest-test

  48 packages built:

- alpine-make-vm-image
- cloud-init
- cloud-utils
- colima
- cot (python39Packages.cot)
- diffoscope
- gnome.gnome-boxes
- libguestfs
- lima
- linuxKernel.packages.linux_4_14.virtualbox
- linuxPackages_4_14_hardened.virtualbox (linuxKernel.packages.linux_4_14_hardened.virtualbox)
- linuxKernel.packages.linux_4_19.virtualbox
- linuxPackages_4_19_hardened.virtualbox (linuxKernel.packages.linux_4_19_hardened.virtualbox)
- linuxKernel.packages.linux_4_4.virtualbox
- linuxKernel.packages.linux_4_9.virtualbox
- linuxKernel.packages.linux_5_10.virtualbox
- linuxPackages_5_10_hardened.virtualbox (linuxKernel.packages.linux_5_10_hardened.virtualbox)
- linuxPackages.virtualbox (linuxKernel.packages.linux_5_15.virtualbox)
- linuxPackages_hardened.virtualbox (linuxPackages_5_15_hardened.virtualbox)
- linuxPackages_latest.virtualbox (linuxKernel.packages.linux_5_16.virtualbox)
- linuxKernel.packages.linux_5_4.virtualbox
- linuxPackages_5_4_hardened.virtualbox (linuxKernel.packages.linux_5_4_hardened.virtualbox)
- linuxPackages_latest-libre.virtualbox (linuxKernel.packages.linux_latest_libre.virtualbox)
- linuxPackages-libre.virtualbox (linuxKernel.packages.linux_libre.virtualbox)
- linuxPackages_lqx.virtualbox (linuxKernel.packages.linux_lqx.virtualbox)
- linuxPackages_testing_bcachefs.virtualbox (linuxKernel.packages.linux_testing_bcachefs.virtualbox)
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- open-watcom-bin
- open-watcom-bin-unwrapped
- out-of-tree
- python310Packages.cot
- python310Packages.guestfs
- python39Packages.guestfs
- qemu
- qemu-utils
- qemu_full
- qemu_kvm
- qemu_test
- qtemu
- quickemu
- solo5
- tests.trivial-builders.references
- vagrant
- virtualbox
- virtualboxHardened
- virtualboxHeadless
- virtualboxWithExtpack
