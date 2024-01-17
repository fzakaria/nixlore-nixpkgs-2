From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] capstone: 4.0.2 -> 5.0.1
Date: Wed, 17 Jan 2024 11:32:31 +0000
Message-ID: <245527.c1895623691@nixpkgs.nixlore.dev>
In-Reply-To: <245527@nixpkgs.nixlore.dev>
References: <245527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245527#issuecomment-1895623691
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 245527` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  20 packages marked as broken and skipped:

- python312Packages.cot
- python312Packages.cot.dist
- python312Packages.karton-autoit-ripper
- python312Packages.karton-autoit-ripper.dist
- python312Packages.karton-config-extractor
- python312Packages.karton-config-extractor.dist
- python312Packages.pwntools
- python312Packages.pwntools.dist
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

  50 packages failed to build:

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
- linuxKernel.packages.linux_6_5.virtualbox
- linuxPackages_6_5_hardened.virtualbox (linuxKernel.packages.linux_6_5_hardened.virtualbox)
- linuxKernel.packages.linux_6_6.virtualbox
- linuxPackages_6_6_hardened.virtualbox (linuxKernel.packages.linux_6_6_hardened.virtualbox)
- linuxPackages_latest.virtualbox (linuxKernel.packages.linux_6_7.virtualbox)
- linuxPackages_latest-libre.virtualbox (linuxKernel.packages.linux_latest_libre.virtualbox)
- linuxPackages-libre.virtualbox (linuxKernel.packages.linux_libre.virtualbox)
- linuxPackages_lqx.virtualbox (linuxKernel.packages.linux_lqx.virtualbox)
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- linuxPackages_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_latest.virtualbox ,linuxPackages_xanmod_stable.virtualbox)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- python311Packages.angr
- python311Packages.angr.dist
- python311Packages.angrcli
- python311Packages.angrcli.dist
- python311Packages.angrop
- python311Packages.angrop.dist
- python312Packages.capstone
- python312Packages.capstone.dist
- python312Packages.capstone_4
- python312Packages.capstone_4.dist
- python312Packages.malduck
- python312Packages.malduck.dist
- python312Packages.qiling
- python312Packages.qiling.dist
- python312Packages.ropgadget
- python312Packages.ropgadget.dist
- python312Packages.ropper
- python312Packages.ropper.dist
- qemu_full
- qemu_full.debug
- qemu_full.ga
- virtualbox
- virtualbox.modsrc
- virtualboxHardened
- virtualboxHardened.modsrc
- virtualboxHeadless
- virtualboxHeadless.modsrc
- virtualboxWithExtpack
- virtualboxWithExtpack.modsrc

  86 packages built:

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
- diffoscope
- diffoscope.dist
- diffoscope.man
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
- lxd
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
- volatility3
- volatility3.dist
- wcc

Looks like there's more packages which depend on capstone 4, like ropper <https://github.com/sashs/Ropper/blob/v1.13.8/requirements.txt#L1>. I'll also check on aarch64 soon

Capstone itself fails to build with this message:
```
error: builder for '/nix/store/q5810l7n3dxwsisx04wackjx36rki55i-python3.12-capstone-4.0.2.drv' failed with exit code 2;
       last 10 log lines:
       > test_xcore.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/r2pbmhh7l7g6f3avk8vg8d33frl4c2sx-python3-3.12.1/bin/python"
       > Check test_basic.py ...
       > Traceback (most recent call last):
       >   File "/build/source/bindings/python/./test_basic.py", line 5, in <module>
       >     from capstone import *
       >   File "/nix/store/fhwq2b9flxcja1c0n1ya574mx5r4p162-python3.12-capstone-4.0.2/lib/python3.12/site-packages/capstone/__init__.py", line 266, in <module>
       >     import distutils.sysconfig
       > ModuleNotFoundError: No module named 'distutils'
       > FAILED
       > make: *** [Makefile:75: check] Error 1
       For full logs, run 'nix log /nix/store/q5810l7n3dxwsisx04wackjx36rki55i-python3.12-capstone-4.0.2.drv'.
```
