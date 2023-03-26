From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wolfssl: 5.5.4 -> 5.6.0
Date: Sun, 26 Mar 2023 09:09:53 +0000
Message-ID: <223153.c1484038909@nixpkgs.nixlore.dev>
In-Reply-To: <223153@nixpkgs.nixlore.dev>
References: <223153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223153#issuecomment-1484038909
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 223153` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox

  31 packages failed to build:

- aqemu
- libubox-wolfssl
- linuxKernel.packages.linux_4_14.virtualbox
- linuxPackages_4_14_hardened.virtualbox (linuxKernel.packages.linux_4_14_hardened.virtualbox)
- linuxKernel.packages.linux_4_19.virtualbox
- linuxPackages_4_19_hardened.virtualbox (linuxKernel.packages.linux_4_19_hardened.virtualbox)
- linuxKernel.packages.linux_5_10.virtualbox
- linuxPackages_5_10_hardened.virtualbox (linuxKernel.packages.linux_5_10_hardened.virtualbox)
- linuxKernel.packages.linux_5_15.virtualbox
- linuxPackages_5_15_hardened.virtualbox (linuxKernel.packages.linux_5_15_hardened.virtualbox)
- linuxKernel.packages.linux_5_4.virtualbox
- linuxPackages_5_4_hardened.virtualbox (linuxKernel.packages.linux_5_4_hardened.virtualbox)
- linuxPackages.virtualbox (linuxKernel.packages.linux_6_1.virtualbox)
- linuxPackages_hardened.virtualbox (linuxPackages_6_1_hardened.virtualbox)
- linuxPackages_latest.virtualbox (linuxKernel.packages.linux_6_2.virtualbox)
- linuxPackages_latest-libre.virtualbox (linuxKernel.packages.linux_latest_libre.virtualbox)
- linuxPackages-libre.virtualbox (linuxKernel.packages.linux_libre.virtualbox)
- linuxPackages_lqx.virtualbox (linuxKernel.packages.linux_lqx.virtualbox)
- linuxPackages_testing_bcachefs.virtualbox (linuxKernel.packages.linux_testing_bcachefs.virtualbox)
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- linuxPackages_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_latest.virtualbox ,linuxPackages_xanmod_stable.virtualbox)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- ustream-ssl-wolfssl
- virtualbox
- virtualbox.modsrc
- virtualboxHardened
- virtualboxHardened.modsrc
- virtualboxHeadless
- virtualboxHeadless.modsrc
- virtualboxWithExtpack
- virtualboxWithExtpack.modsrc

  60 packages built:

- alpine-make-vm-image
- cloud-init
- cloud-init.dist
- cloud-utils
- cloud-utils.guest
- colima
- cot (python310Packages.cot)
- cot.dist (python310Packages.cot.dist)
- diffoscope
- diffoscope.dist
- diffoscope.man
- gnome.gnome-boxes
- guestfs-tools
- libguestfs
- lima
- lima-bin
- multipass
- open-watcom-bin
- open-watcom-bin-unwrapped
- out-of-tree
- python310Packages.guestfs
- python310Packages.guestfs.dist
- python311Packages.cot
- python311Packages.cot.dist
- python311Packages.guestfs
- python311Packages.guestfs.dist
- qemu
- qemu-utils
- qemu.debug
- qemu.ga
- qemu_full
- qemu_full.debug
- qemu_full.ga
- qemu_kvm
- qemu_kvm.debug
- qemu_kvm.ga
- qemu_test
- qemu_test.debug
- qemu_test.ga
- qemu_xen (qemu_xen_4_15)
- qemu_xen-light (qemu_xen_4_15-light)
- qemu_xen-light.debug (qemu_xen_4_15-light.debug)
- qemu_xen-light.ga (qemu_xen_4_15-light.ga)
- qemu_xen.debug (qemu_xen_4_15.debug)
- qemu_xen.ga (qemu_xen_4_15.ga)
- qtemu
- quickemu
- rpcs3
- simh
- solo5
- solo5.debug
- tests.testers.nixosTest-example
- tests.trivial-builders.references
- vagrant
- vde2
- wolfssl
- wolfssl.dev
- wolfssl.doc
- wolfssl.lib
- zpool-auto-expand-partitions
