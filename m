From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capstone: build with cmake
Date: Thu, 15 Jun 2023 15:11:04 +0000
Message-ID: <237939.c1593258932@nixpkgs.nixlore.dev>
In-Reply-To: <237939@nixpkgs.nixlore.dev>
References: <237939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237939#issuecomment-1593258932
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 237939` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages marked as broken and skipped:

- aqemu
- ocamlPackages.ocaml-freestanding
- python310Packages.karton-autoit-ripper
- python310Packages.karton-autoit-ripper.dist
- python310Packages.karton-config-extractor
- python310Packages.karton-config-extractor.dist
- python310Packages.malduck
- python310Packages.malduck.dist
- python311Packages.karton-autoit-ripper
- python311Packages.karton-autoit-ripper.dist
- python311Packages.karton-config-extractor
- python311Packages.karton-config-extractor.dist
- python311Packages.malduck
- python311Packages.malduck.dist

  142 packages built:

- adenum
- alpine-make-vm-image
- boomerang
- capstone
- cloud-init
- cloud-init.dist
- cloud-utils
- cloud-utils.guest
- colima
- cot (python310Packages.cot)
- cot.dist (python310Packages.cot.dist)
- cutter
- diffoscope
- diffoscope.dist
- diffoscope.man
- edb
- edl
- edl.dist
- gef
- gnome.gnome-boxes
- guestfs-tools
- iaito
- imhex
- libguestfs
- libguestfs-with-appliance
- lima
- lima-bin
- linuxKernel.packages.linux_4_14.virtualbox
- linuxKernel.packages.linux_4_14_hardened.virtualbox
- linuxKernel.packages.linux_4_19.virtualbox
- linuxKernel.packages.linux_4_19_hardened.virtualbox
- linuxKernel.packages.linux_5_10.virtualbox
- linuxKernel.packages.linux_5_10_hardened.virtualbox
- linuxKernel.packages.linux_5_15.virtualbox
- linuxKernel.packages.linux_5_15_hardened.virtualbox
- linuxKernel.packages.linux_5_4.virtualbox
- linuxKernel.packages.linux_5_4_hardened.virtualbox
- linuxKernel.packages.linux_6_1.virtualbox
- linuxKernel.packages.linux_hardened.virtualbox (linuxKernel.packages.linux_6_1_hardened.virtualbox)
- linuxKernel.packages.linux_6_3.virtualbox
- linuxKernel.packages.linux_latest_libre.virtualbox
- linuxKernel.packages.linux_libre.virtualbox
- linuxKernel.packages.linux_lqx.virtualbox
- linuxKernel.packages.linux_testing_bcachefs.virtualbox
- linuxKernel.packages.linux_xanmod.virtualbox
- linuxKernel.packages.linux_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_stable.virtualbox)
- linuxKernel.packages.linux_zen.virtualbox
- multipass
- open-watcom-bin
- open-watcom-bin-unwrapped
- out-of-tree
- pwndbg
- pwntools (python310Packages.pwntools)
- pwntools.dist (python310Packages.pwntools.dist)
- pynitrokey
- pynitrokey.dist
- pyocd (python310Packages.pyocd)
- pyocd.dist (python310Packages.pyocd.dist)
- python310Packages.angr
- python310Packages.angr.dist
- python310Packages.angrcli
- python310Packages.angrcli.dist
- python310Packages.angrop
- python310Packages.angrop.dist
- python310Packages.capstone
- python310Packages.capstone.dist
- python310Packages.guestfs
- python310Packages.guestfs.dist
- python310Packages.qiling
- python310Packages.qiling.dist
- python310Packages.r2pipe
- python310Packages.r2pipe.dist
- ropgadget (python310Packages.ropgadget)
- ropgadget.dist (python310Packages.ropgadget.dist)
- python310Packages.ropper
- python310Packages.ropper.dist
- python310Packages.spsdk
- python310Packages.spsdk.dist
- python310Packages.telfhash
- python310Packages.telfhash.dist
- python311Packages.angr
- python311Packages.angr.dist
- python311Packages.angrcli
- python311Packages.angrcli.dist
- python311Packages.angrop
- python311Packages.angrop.dist
- python311Packages.capstone
- python311Packages.capstone.dist
- python311Packages.cot
- python311Packages.cot.dist
- python311Packages.guestfs
- python311Packages.guestfs.dist
- python311Packages.pwntools
- python311Packages.pwntools.dist
- python311Packages.pyocd
- python311Packages.pyocd.dist
- python311Packages.qiling
- python311Packages.qiling.dist
- python311Packages.r2pipe
- python311Packages.r2pipe.dist
- python311Packages.ropgadget
- python311Packages.ropgadget.dist
- python311Packages.ropper
- python311Packages.ropper.dist
- python311Packages.spsdk
- python311Packages.spsdk.dist
- python311Packages.telfhash
- python311Packages.telfhash.dist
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
- qtemu
- quickemu
- radare2
- rehex
- rizin
- solo5
- solo5.debug
- tracy
- vagrant
- virtualbox
- virtualbox.modsrc
- virtualboxHardened
- virtualboxHardened.modsrc
- virtualboxHeadless
- virtualboxHeadless.modsrc
- virtualboxWithExtpack
- virtualboxWithExtpack.modsrc
- volatility3
- volatility3.dist
- wcc
- zpool-auto-expand-partitions
