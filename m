From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] qemu: add patches for CVE-2022-4172 & CVE-2022-4144
Date: Sat, 17 Dec 2022 19:51:30 +0000
Message-ID: <206544.c1356442524@nixpkgs.nixlore.dev>
In-Reply-To: <206544@nixpkgs.nixlore.dev>
References: <206544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206544#issuecomment-1356442524
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 206544` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- aqemu
- linuxKernel.packages.hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light

  23 packages failed to build:

- linuxKernel.packages.linux_4_14.virtualbox
- linuxPackages_4_14_hardened.virtualbox (linuxKernel.packages.linux_4_14_hardened.virtualbox)
- linuxKernel.packages.linux_4_19.virtualbox
- linuxPackages_4_19_hardened.virtualbox (linuxKernel.packages.linux_4_19_hardened.virtualbox)
- linuxKernel.packages.linux_5_10.virtualbox
- linuxPackages_5_10_hardened.virtualbox (linuxKernel.packages.linux_5_10_hardened.virtualbox)
- linuxPackages.virtualbox (linuxKernel.packages.linux_5_15.virtualbox)
- linuxPackages_hardened.virtualbox (linuxPackages_5_15_hardened.virtualbox)
- linuxKernel.packages.linux_5_4.virtualbox
- linuxKernel.packages.linux_6_0.virtualbox
- linuxKernel.packages.linux_6_0_hardened.virtualbox
- linuxPackages_latest.virtualbox (linuxKernel.packages.linux_6_1.virtualbox)
- linuxPackages_latest-libre.virtualbox (linuxKernel.packages.linux_latest_libre.virtualbox)
- linuxPackages-libre.virtualbox (linuxKernel.packages.linux_libre.virtualbox)
- linuxPackages_lqx.virtualbox (linuxKernel.packages.linux_lqx.virtualbox)
- linuxPackages_testing_bcachefs.virtualbox (linuxKernel.packages.linux_testing_bcachefs.virtualbox)
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- linuxPackages_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_latest.virtualbox ,linuxPackages_xanmod_stable.virtualbox)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- virtualbox
- virtualboxHardened
- virtualboxHeadless
- virtualboxWithExtpack

  26 packages built:

- alpine-make-vm-image
- cloud-init
- cloud-utils
- colima
- cot (python310Packages.cot)
- gnome.gnome-boxes
- guestfs-tools
- libguestfs
- lima
- open-watcom-bin
- open-watcom-bin-unwrapped
- out-of-tree
- python310Packages.guestfs
- python39Packages.cot
- python39Packages.guestfs
- qemu
- qemu-utils
- qemu_full
- qemu_kvm
- qemu_test
- qtemu
- quickemu
- solo5
- tests.testers.nixosTest-example
- vagrant
- zpool-auto-expand-partitions
