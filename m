From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] capstone: 4.0.2 -> 5.0.1
Date: Mon, 08 Apr 2024 07:11:52 +0000
Message-ID: <245527.c2042017928@nixpkgs.nixlore.dev>
In-Reply-To: <245527@nixpkgs.nixlore.dev>
References: <245527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245527#issuecomment-2042017928
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 245527` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  33 packages marked as broken and skipped:

- linuxKernel.packages.linux_6_5.virtualbox
- linuxKernel.packages.linux_6_5_hardened.virtualbox
- linuxKernel.packages.linux_6_7.virtualbox
- linuxPackages_6_5_hardened.virtualbox
- lxd
- python312Packages.capstone
- python312Packages.capstone.dist
- python312Packages.karton-autoit-ripper
- python312Packages.karton-autoit-ripper.dist
- python312Packages.karton-config-extractor
- python312Packages.karton-config-extractor.dist
- python312Packages.malduck
- python312Packages.malduck.dist
- python312Packages.pwntools
- python312Packages.pwntools.dist
- python312Packages.qiling
- python312Packages.qiling.dist
- python312Packages.ropgadget
- python312Packages.ropgadget.dist
- python312Packages.ropper
- python312Packages.ropper.dist
- qemu_xen
- qemu_xen-light
- qemu_xen-light.debug
- qemu_xen-light.ga
- qemu_xen.debug
- qemu_xen.ga
- qemu_xen_4_15
- qemu_xen_4_15-light
- qemu_xen_4_15-light.debug
- qemu_xen_4_15-light.ga
- qemu_xen_4_15.debug
- qemu_xen_4_15.ga

  7 packages failed to build:

- diffoscope
- diffoscope.dist
- diffoscope.man
- python312Packages.capstone_4
- python312Packages.capstone_4.dist
- python312Packages.cot
- python312Packages.cot.dist

  118 packages built:

- adenum
- bloaty
- boomerang
- capstone
- capstone_4
- colima
- cot (python311Packages.cot)
- cot.dist (python311Packages.cot.dist)
- cutter
- rizinPlugins.jsdec (cutterPlugins.jsdec)
- cutterPlugins.rz-ghidra
- edl
- edl.dist
- gef
- guestfs-tools
- iaito
- imhex
- incus
- libguestfs
- lima
- lima-bin
- linuxKernel.packages.linux_4_19.virtualbox
- linuxPackages_4_19_hardened.virtualbox (linuxKernel.packages.linux_4_19_hardened.virtualbox)
- linuxKernel.packages.linux_5_10.virtualbox
- linuxPackages_5_10_hardened.virtualbox (linuxKernel.packages.linux_5_10_hardened.virtualbox)
- linuxKernel.packages.linux_5_15.virtualbox
- linuxPackages_5_15_hardened.virtualbox (linuxKernel.packages.linux_5_15_hardened.virtualbox)
- linuxKernel.packages.linux_5_4.virtualbox
- linuxPackages_5_4_hardened.virtualbox (linuxKernel.packages.linux_5_4_hardened.virtualbox)
- linuxKernel.packages.linux_6_1.virtualbox
- linuxPackages_6_1_hardened.virtualbox (linuxKernel.packages.linux_6_1_hardened.virtualbox)
- linuxPackages.virtualbox (linuxKernel.packages.linux_6_6.virtualbox)
- linuxPackages_hardened.virtualbox (linuxPackages_6_6_hardened.virtualbox)
- linuxPackages_latest-libre.virtualbox (linuxKernel.packages.linux_latest_libre.virtualbox)
- linuxPackages-libre.virtualbox (linuxKernel.packages.linux_libre.virtualbox)
- linuxPackages_lqx.virtualbox (linuxKernel.packages.linux_lqx.virtualbox)
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- linuxPackages_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_latest.virtualbox ,linuxPackages_xanmod_stable.virtualbox)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- linuxPackages_latest.virtualbox
- mkosi-full
- mkosi-full.dist
- mkosi-full.man
- multipass
- open-watcom-bin
- open-watcom-bin-unwrapped
- out-of-tree
- pwndbg
- pwntools (python311Packages.pwntools)
- pwntools.dist (python311Packages.pwntools.dist)
- python311Packages.angr
- python311Packages.angr.dist
- python311Packages.angrcli
- python311Packages.angrcli.dist
- python311Packages.angrop
- python311Packages.angrop.dist
- python311Packages.capstone
- python311Packages.capstone.dist
- python311Packages.capstone_4
- python311Packages.capstone_4.dist
- python311Packages.guestfs
- python311Packages.guestfs.dist
- python311Packages.karton-autoit-ripper
- python311Packages.karton-autoit-ripper.dist
- python311Packages.karton-config-extractor
- python311Packages.karton-config-extractor.dist
- python311Packages.malduck
- python311Packages.malduck.dist
- python311Packages.qiling
- python311Packages.qiling.dist
- python311Packages.r2pipe
- python311Packages.r2pipe.dist
- ropgadget (python311Packages.ropgadget)
- ropgadget.dist (python311Packages.ropgadget.dist)
- python311Packages.ropper
- python311Packages.ropper.dist
- python311Packages.telfhash
- python311Packages.telfhash.dist
- python312Packages.guestfs
- python312Packages.guestfs.dist
- python312Packages.r2pipe
- python312Packages.r2pipe.dist
- qemu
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
- rizinPlugins.rz-ghidra
- solo5
- solo5.debug
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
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

Diffoscope was already known before to be broken for other reasons.
