From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] capstone: 4.0.2 -> 5.0.1
Date: Wed, 26 Jul 2023 21:37:03 +0000
Message-ID: <245527.c1652530668@nixpkgs.nixlore.dev>
In-Reply-To: <245527@nixpkgs.nixlore.dev>
References: <245527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245527#issuecomment-1652530668
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 245527` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages marked as broken and skipped:

- aqemu
- linuxKernel.packages.hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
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

  81 packages failed to build:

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
- edb
- gnome.gnome-boxes
- guestfs-tools
- libguestfs
- lima
- lima-bin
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
- linuxKernel.packages.linux_6_3.virtualbox
- linuxPackages_6_3_hardened.virtualbox (linuxKernel.packages.linux_6_3_hardened.virtualbox)
- linuxPackages_latest.virtualbox (linuxKernel.packages.linux_6_4.virtualbox)
- linuxPackages_6_4_hardened.virtualbox (linuxKernel.packages.linux_6_4_hardened.virtualbox)
- linuxPackages_latest-libre.virtualbox (linuxKernel.packages.linux_latest_libre.virtualbox)
- linuxPackages-libre.virtualbox (linuxKernel.packages.linux_libre.virtualbox)
- linuxPackages_lqx.virtualbox (linuxKernel.packages.linux_lqx.virtualbox)
- linuxPackages_testing_bcachefs.virtualbox (linuxKernel.packages.linux_testing_bcachefs.virtualbox)
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- linuxPackages_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_latest.virtualbox ,linuxPackages_xanmod_stable.virtualbox)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- multipass
- open-watcom-bin
- open-watcom-bin-unwrapped
- out-of-tree
- pynitrokey
- pynitrokey.dist
- pyocd (python310Packages.pyocd)
- pyocd.dist (python310Packages.pyocd.dist)
- python310Packages.guestfs
- python310Packages.guestfs.dist
- python310Packages.spsdk
- python310Packages.spsdk.dist
- python311Packages.cot
- python311Packages.cot.dist
- python311Packages.guestfs
- python311Packages.guestfs.dist
- python311Packages.pyocd
- python311Packages.pyocd.dist
- python311Packages.spsdk
- python311Packages.spsdk.dist
- qemu
- qemu-utils
- qemu.debug
- qemu.ga
- qemu_full
- qemu_full.debug
- qemu_full.ga
- qtemu
- quickemu
- solo5
- solo5.debug
- vagrant
- virtualbox
- virtualbox.modsrc
- virtualboxHardened
- virtualboxHardened.modsrc
- virtualboxHeadless
- virtualboxHeadless.modsrc
- virtualboxWithExtpack
- virtualboxWithExtpack.modsrc
- zpool-auto-expand-partitions

  78 packages built:

- adenum
- boomerang
- capstone
- cutter
- edl
- edl.dist
- gef
- iaito
- imhex
- pwndbg
- pwntools (python310Packages.pwntools)
- pwntools.dist (python310Packages.pwntools.dist)
- python310Packages.angr
- python310Packages.angr.dist
- python310Packages.angrcli
- python310Packages.angrcli.dist
- python310Packages.angrop
- python310Packages.angrop.dist
- python310Packages.capstone
- python310Packages.capstone.dist
- python310Packages.karton-autoit-ripper
- python310Packages.karton-autoit-ripper.dist
- python310Packages.karton-config-extractor
- python310Packages.karton-config-extractor.dist
- python310Packages.malduck
- python310Packages.malduck.dist
- python310Packages.qiling
- python310Packages.qiling.dist
- python310Packages.r2pipe
- python310Packages.r2pipe.dist
- ropgadget (python310Packages.ropgadget)
- ropgadget.dist (python310Packages.ropgadget.dist)
- python310Packages.ropper
- python310Packages.ropper.dist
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
- python311Packages.karton-autoit-ripper
- python311Packages.karton-autoit-ripper.dist
- python311Packages.karton-config-extractor
- python311Packages.karton-config-extractor.dist
- python311Packages.malduck
- python311Packages.malduck.dist
- python311Packages.pwntools
- python311Packages.pwntools.dist
- python311Packages.qiling
- python311Packages.qiling.dist
- python311Packages.r2pipe
- python311Packages.r2pipe.dist
- python311Packages.ropgadget
- python311Packages.ropgadget.dist
- python311Packages.ropper
- python311Packages.ropper.dist
- python311Packages.telfhash
- python311Packages.telfhash.dist
- qemu_kvm
- qemu_kvm.debug
- qemu_kvm.ga
- qemu_test
- qemu_test.debug
- qemu_test.ga
- radare2
- rehex
- rizin
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
- tracy
- volatility3
- volatility3.dist
- wcc

Qemu build error:
```bash
FAILED: libqemu-tricore-softmmu.fa.p/disas.c.o
gcc -m64 -mcx16 -Ilibqemu-tricore-softmmu.fa.p -I. -I.. -Itarget/tricore -I../target/tricore -Iqapi -Itrace -Iui -Iui/shader -I/nix/store/0rnx7rc87hwkbrhsys7mgwq4jw6pz7ma-zlib-1.2.13-dev/include -I/nix/store/gyyjf>
In file included from /nix/store/qsl84jnxy8mpr3lsk2r17gdpqnggkipm-capstone-5.0-post1/include/capstone/capstone.h:327,
                 from /build/qemu-8.0.3/include/disas/capstone.h:6,
                 from ../disas.c:8:
/nix/store/qsl84jnxy8mpr3lsk2r17gdpqnggkipm-capstone-5.0-post1/include/capstone/tricore.h:561:3: error: 'tricore_feature' redeclared as different kind of symbol
  561 | } tricore_feature;
      |   ^~~~~~~~~~~~~~~
In file included from /build/qemu-8.0.3/include/disas/disas.h:7,
                 from ../disas.c:7:
../target/tricore/cpu.h:261:19: note: previous definition of 'tricore_feature' with type 'int(CPUTriCoreState *, int)' {aka 'int(struct CPUArchState *, int)'}
  261 | static inline int tricore_feature(CPUTriCoreState *env, int feature)
      |                   ^~~~~~~~~~~~~~~
```
Currently broken qemu and virtualbox :(
Maybe create `capstone_5` version, instead of updating actual one.
Or create `capstone_4` and replace it in `qemu`, `pyocd` - probably there are only two incompatible packages.
