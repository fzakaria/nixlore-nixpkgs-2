From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capstone: 4.0.2 -> 5.0.1
Date: Sun, 03 Sep 2023 04:00:07 +0000
Message-ID: <252945.c1704000431@nixpkgs.nixlore.dev>
In-Reply-To: <252945@nixpkgs.nixlore.dev>
References: <252945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252945#issuecomment-1704000431
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of running nixpkgs-review:
```
14 packages marked as broken and skipped:
linuxKernel.packages.hardkernel_4_14.virtualbox linuxPackages_hardkernel_latest.virtualbox qemu_xen qemu_xen-light qemu_xen-light.debug qemu_xen-light.ga qemu_xen.debug qemu_xen.ga qemu_xen_4_15 qemu_xen_4_15-light qemu_xen_4_15-light.debug qemu_xen_4_15-light.ga qemu_xen_4_15.debug qemu_xen_4_15.ga

127 packages failed to build:
adenum colima cot cot.dist diffoscope diffoscope.dist diffoscope.man edb edl edl.dist gef guestfs-tools libguestfs lima lima-bin linuxKernel.packages.linux_4_14.virtualbox linuxPackages_4_14_hardened.virtualbox linuxKernel.packages.linux_4_19.virtualbox linuxPackages_4_19_hardened.virtualbox linuxKernel.packages.linux_5_10.virtualbox linuxPackages_5_10_hardened.virtualbox linuxKernel.packages.linux_5_15.virtualbox linuxPackages_5_15_hardened.virtualbox linuxKernel.packages.linux_5_4.virtualbox linuxPackages_5_4_hardened.virtualbox linuxPackages.virtualbox linuxPackages_hardened.virtualbox linuxKernel.packages.linux_6_4.virtualbox linuxPackages_6_4_hardened.virtualbox linuxPackages_latest.virtualbox linuxPackages_latest-libre.virtualbox linuxPackages-libre.virtualbox linuxPackages_lqx.virtualbox linuxPackages_testing_bcachefs.virtualbox linuxPackages_xanmod.virtualbox linuxPackages_xanmod_latest.virtualbox linuxPackages_zen.virtualbox multipass open-watcom-bin open-watcom-bin-unwrapped out-of-tree pwndbg pwntools pwntools.dist pynitrokey pynitrokey.dist pyocd pyocd.dist python310Packages.angr python310Packages.angr.dist python310Packages.angrcli python310Packages.angrcli.dist python310Packages.angrop python310Packages.angrop.dist python310Packages.capstone python310Packages.capstone.dist python310Packages.guestfs python310Packages.guestfs.dist python310Packages.karton-autoit-ripper python310Packages.karton-autoit-ripper.dist python310Packages.karton-config-extractor python310Packages.karton-config-extractor.dist python310Packages.malduck python310Packages.malduck.dist python310Packages.qiling python310Packages.qiling.dist ropgadget ropgadget.dist python310Packages.ropper python310Packages.ropper.dist python310Packages.spsdk python310Packages.spsdk.dist python310Packages.telfhash python310Packages.telfhash.dist python311Packages.angr python311Packages.angr.dist python311Packages.angrcli python311Packages.angrcli.dist python311Packages.angrop python311Packages.angrop.dist python311Packages.capstone python311Packages.capstone.dist python311Packages.cot python311Packages.cot.dist python311Packages.guestfs python311Packages.guestfs.dist python311Packages.karton-autoit-ripper python311Packages.karton-autoit-ripper.dist python311Packages.karton-config-extractor python311Packages.karton-config-extractor.dist python311Packages.malduck python311Packages.malduck.dist python311Packages.pwntools python311Packages.pwntools.dist python311Packages.pyocd python311Packages.pyocd.dist python311Packages.qiling python311Packages.qiling.dist python311Packages.ropgadget python311Packages.ropgadget.dist python311Packages.ropper python311Packages.ropper.dist python311Packages.spsdk python311Packages.spsdk.dist python311Packages.telfhash python311Packages.telfhash.dist qemu qemu.debug qemu.ga qemu_full qemu_full.debug qemu_full.ga qtemu quickemu solo5 solo5.debug vagrant virtualbox virtualbox.modsrc virtualboxHardened virtualboxHardened.modsrc virtualboxHeadless virtualboxHeadless.modsrc virtualboxWithExtpack virtualboxWithExtpack.modsrc volatility3 volatility3.dist

35 packages built:
alpine-make-vm-image boomerang capstone cloud-init cloud-init.dist cloud-utils cloud-utils.guest cutter rizinPlugins.jsdec cutterPlugins.rz-ghidra gnome.gnome-boxes iaito imhex lxd python310Packages.r2pipe python310Packages.r2pipe.dist python311Packages.r2pipe python311Packages.r2pipe.dist qemu-utils qemu_kvm qemu_kvm.debug qemu_kvm.ga qemu_test qemu_test.debug qemu_test.ga radare2 rehex rizin rizinPlugins.rz-ghidra tests.testers.nixosTest-example tests.testers.runNixOSTest-example tests.trivial-builders.references tracy wcc zpool-auto-expand-partitions
```
