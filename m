From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: put virtiofsd in bin/
Date: Thu, 03 Mar 2022 21:06:17 +0000
Message-ID: <162635.c1058495396@nixpkgs.nixlore.dev>
In-Reply-To: <162635@nixpkgs.nixlore.dev>
References: <162635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162635#issuecomment-1058495396
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 162635` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

<hr>

As the author of the [preceding PR](https://github.com/NixOS/nixpkgs/pull/153007) this looks mergeable. I didn't test the priority though.
```
[nix-shell:~/.cache/nixpkgs-review/pr-162635]$ virtiofsd --version
virtiofsd version 6.2.0
Copyright (c) 2003-2021 Fabrice Bellard and the QEMU Project developers
using FUSE kernel interface version 7.33
```
