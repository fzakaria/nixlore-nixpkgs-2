From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bcachefs: 2023-06-28 -> 2023-09-12
Date: Thu, 31 Aug 2023 17:48:38 +0000
Message-ID: <252348.c1701499015@nixpkgs.nixlore.dev>
In-Reply-To: <252348@nixpkgs.nixlore.dev>
References: <252348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252348#issuecomment-1701499015
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 252348` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  42 packages marked as broken and skipped:

- linuxKernel.packages.linux_testing_bcachefs.akvcam
- linuxKernel.packages.linux_testing_bcachefs.can-isotp
- linuxKernel.packages.linux_testing_bcachefs.dddvb
- linuxKernel.packages.linux_testing_bcachefs.intel-speed-select
- linuxKernel.packages.linux_testing_bcachefs.ixgbevf
- linuxKernel.packages.linux_testing_bcachefs.lkrg
- linuxKernel.packages.linux_testing_bcachefs.mxu11x0
- linuxKernel.packages.linux_testing_bcachefs.ndiswrapper
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_legacy340
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_legacy340.bin
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_legacy390
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_testing_bcachefs.nvidiabl
- linuxKernel.packages.linux_testing_bcachefs.phc-intel
- linuxKernel.packages.linux_testing_bcachefs.r8125
- linuxKernel.packages.linux_testing_bcachefs.r8168
- linuxKernel.packages.linux_testing_bcachefs.rtl8188eus-aircrack
- linuxKernel.packages.linux_testing_bcachefs.tbs
- linuxKernel.packages.linux_testing_bcachefs.zfs
- linuxKernel.packages.linux_testing_bcachefs.zfsStable
- linuxKernel.packages.linux_testing_bcachefs.zfsUnstable
- linuxPackages_testing_bcachefs.akvcam
- linuxPackages_testing_bcachefs.can-isotp
- linuxPackages_testing_bcachefs.dddvb
- linuxPackages_testing_bcachefs.intel-speed-select
- linuxPackages_testing_bcachefs.ixgbevf
- linuxPackages_testing_bcachefs.lkrg
- linuxPackages_testing_bcachefs.mxu11x0
- linuxPackages_testing_bcachefs.ndiswrapper
- linuxPackages_testing_bcachefs.nvidia_x11_legacy340
- linuxPackages_testing_bcachefs.nvidia_x11_legacy340.bin
- linuxPackages_testing_bcachefs.nvidia_x11_legacy390
- linuxPackages_testing_bcachefs.nvidia_x11_legacy390.bin
- linuxPackages_testing_bcachefs.nvidiabl
- linuxPackages_testing_bcachefs.phc-intel
- linuxPackages_testing_bcachefs.r8125
- linuxPackages_testing_bcachefs.r8168
- linuxPackages_testing_bcachefs.rtl8188eus-aircrack
- linuxPackages_testing_bcachefs.tbs
- linuxPackages_testing_bcachefs.zfs
- linuxPackages_testing_bcachefs.zfsStable
- linuxPackages_testing_bcachefs.zfsUnstable

  19 packages failed to build:

- linuxPackages_testing_bcachefs.apfs (linuxKernel.packages.linux_testing_bcachefs.apfs)
- linuxPackages_testing_bcachefs.cryptodev (linuxKernel.packages.linux_testing_bcachefs.cryptodev)
- linuxPackages_testing_bcachefs.ddcci-driver (linuxKernel.packages.linux_testing_bcachefs.ddcci-driver)
- linuxPackages_testing_bcachefs.dpdk (linuxKernel.packages.linux_testing_bcachefs.dpdk)
- linuxPackages_testing_bcachefs.dpdk.doc (linuxKernel.packages.linux_testing_bcachefs.dpdk.doc)
- linuxPackages_testing_bcachefs.dpdk.kmod (linuxKernel.packages.linux_testing_bcachefs.dpdk.kmod)
- linuxPackages_testing_bcachefs.hyperv-daemons (linuxKernel.packages.linux_testing_bcachefs.hyperv-daemons)
- linuxPackages_testing_bcachefs.ipu6-drivers (linuxKernel.packages.linux_testing_bcachefs.ipu6-drivers)
- linuxPackages_testing_bcachefs.isgx (linuxKernel.packages.linux_testing_bcachefs.isgx)
- linuxPackages_testing_bcachefs.kvdo (linuxKernel.packages.linux_testing_bcachefs.kvdo)
- linuxPackages_testing_bcachefs.mba6x_bl (linuxKernel.packages.linux_testing_bcachefs.mba6x_bl)
- linuxPackages_testing_bcachefs.mbp2018-bridge-drv (linuxKernel.packages.linux_testing_bcachefs.mbp2018-bridge-drv)
- linuxPackages_testing_bcachefs.openafs (linuxKernel.packages.linux_testing_bcachefs.openafs ,linuxPackages_testing_bcachefs.openafs_1_8)
- linuxPackages_testing_bcachefs.prl-tools (linuxKernel.packages.linux_testing_bcachefs.prl-tools)
- linuxPackages_testing_bcachefs.rtl8821cu (linuxKernel.packages.linux_testing_bcachefs.rtl8821cu)
- linuxPackages_testing_bcachefs.system76-acpi (linuxKernel.packages.linux_testing_bcachefs.system76-acpi)
- linuxPackages_testing_bcachefs.virtio_vmmci (linuxKernel.packages.linux_testing_bcachefs.virtio_vmmci)
- linuxPackages_testing_bcachefs.virtualboxGuestAdditions (linuxKernel.packages.linux_testing_bcachefs.virtualboxGuestAdditions)
- linuxPackages_testing_bcachefs.vmware (linuxKernel.packages.linux_testing_bcachefs.vmware)

  90 packages built:

- bcachefs-tools
- linux_testing_bcachefs (linuxPackages_testing_bcachefs.kernel)
- linux_testing_bcachefs.dev (linuxPackages_testing_bcachefs.kernel.dev)
- linuxPackages_testing_bcachefs.acpi_call (linuxKernel.packages.linux_testing_bcachefs.acpi_call)
- linuxPackages_testing_bcachefs.asus-ec-sensors (linuxKernel.packages.linux_testing_bcachefs.asus-ec-sensors)
- linuxPackages_testing_bcachefs.asus-wmi-sensors (linuxKernel.packages.linux_testing_bcachefs.asus-wmi-sensors)
- linuxPackages_testing_bcachefs.ax99100 (linuxKernel.packages.linux_testing_bcachefs.ax99100)
- linuxPackages_testing_bcachefs.batman_adv (linuxKernel.packages.linux_testing_bcachefs.batman_adv)
- linuxPackages_testing_bcachefs.bbswitch (linuxKernel.packages.linux_testing_bcachefs.bbswitch)
- linuxPackages_testing_bcachefs.broadcom_sta (linuxKernel.packages.linux_testing_bcachefs.broadcom_sta)
- linuxPackages_testing_bcachefs.ch9344 (linuxKernel.packages.linux_testing_bcachefs.ch9344)
- linuxPackages_testing_bcachefs.chipsec (linuxKernel.packages.linux_testing_bcachefs.chipsec)
- linuxPackages_testing_bcachefs.chipsec.dist (linuxKernel.packages.linux_testing_bcachefs.chipsec.dist)
- linuxPackages_testing_bcachefs.cpupower (linuxKernel.packages.linux_testing_bcachefs.cpupower)
- linuxPackages_testing_bcachefs.digimend (linuxKernel.packages.linux_testing_bcachefs.digimend)
- linuxPackages_testing_bcachefs.dpdk-kmods (linuxKernel.packages.linux_testing_bcachefs.dpdk-kmods)
- linuxPackages_testing_bcachefs.ena (linuxKernel.packages.linux_testing_bcachefs.ena)
- linuxPackages_testing_bcachefs.evdi (linuxKernel.packages.linux_testing_bcachefs.evdi)
- linuxPackages_testing_bcachefs.facetimehd (linuxKernel.packages.linux_testing_bcachefs.facetimehd)
- linuxPackages_testing_bcachefs.fanout (linuxKernel.packages.linux_testing_bcachefs.fanout)
- linuxPackages_testing_bcachefs.fwts-efi-runtime (linuxKernel.packages.linux_testing_bcachefs.fwts-efi-runtime)
- linuxPackages_testing_bcachefs.gcadapter-oc-kmod (linuxKernel.packages.linux_testing_bcachefs.gcadapter-oc-kmod)
- linuxPackages_testing_bcachefs.hid-ite8291r3 (linuxKernel.packages.linux_testing_bcachefs.hid-ite8291r3)
- linuxPackages_testing_bcachefs.hyperv-daemons.bin (linuxKernel.packages.linux_testing_bcachefs.hyperv-daemons.bin)
- linuxPackages_testing_bcachefs.hyperv-daemons.lib (linuxKernel.packages.linux_testing_bcachefs.hyperv-daemons.lib)
- linuxPackages_testing_bcachefs.it87 (linuxKernel.packages.linux_testing_bcachefs.it87)
- linuxPackages_testing_bcachefs.ithc (linuxKernel.packages.linux_testing_bcachefs.ithc)
- linuxPackages_testing_bcachefs.ivsc-driver (linuxKernel.packages.linux_testing_bcachefs.ivsc-driver)
- linuxPackages_testing_bcachefs.jool (linuxKernel.packages.linux_testing_bcachefs.jool)
- linuxPackages_testing_bcachefs.kvmfr (linuxKernel.packages.linux_testing_bcachefs.kvmfr)
- linuxPackages_testing_bcachefs.lenovo-legion-module (linuxKernel.packages.linux_testing_bcachefs.lenovo-legion-module)
- linuxPackages_testing_bcachefs.linux-gpib (linuxKernel.packages.linux_testing_bcachefs.linux-gpib)
- linuxPackages_testing_bcachefs.liquidtux (linuxKernel.packages.linux_testing_bcachefs.liquidtux)
- linuxPackages_testing_bcachefs.lttng-modules (linuxKernel.packages.linux_testing_bcachefs.lttng-modules)
- linuxPackages_testing_bcachefs.mwprocapture (linuxKernel.packages.linux_testing_bcachefs.mwprocapture)
- linuxPackages_testing_bcachefs.netatop (linuxKernel.packages.linux_testing_bcachefs.netatop)
- linuxPackages_testing_bcachefs.new-lg4ff (linuxKernel.packages.linux_testing_bcachefs.new-lg4ff)
- linuxPackages_testing_bcachefs.nvidia_x11 (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11 ,linuxPackages_testing_bcachefs.nvidia_x11_beta ,linuxPackages_testing_bcachefs.nvidia_x11_production)
- linuxPackages_testing_bcachefs.nvidia_x11.bin (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11.bin ,linuxPackages_testing_bcachefs.nvidia_x11_beta.bin ,linuxPackages_testing_bcachefs.nvidia_x11_production.bin)
- linuxPackages_testing_bcachefs.nvidia_x11.firmware (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11.firmware ,linuxPackages_testing_bcachefs.nvidia_x11_beta.firmware ,linuxPackages_testing_bcachefs.nvidia_x11_production.firmware)
- linuxPackages_testing_bcachefs.nvidia_x11.lib32 (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11.lib32 ,linuxPackages_testing_bcachefs.nvidia_x11_beta.lib32 ,linuxPackages_testing_bcachefs.nvidia_x11_production.lib32)
- linuxPackages_testing_bcachefs.nvidia_x11_beta_open (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_beta_open ,linuxPackages_testing_bcachefs.nvidia_x11_production_open ,linuxPackages_testing_bcachefs.nvidia_x11_stable_open)
- linuxPackages_testing_bcachefs.nvidia_x11_legacy470 (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_legacy470)
- linuxPackages_testing_bcachefs.nvidia_x11_legacy470.bin (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_legacy470.bin)
- linuxPackages_testing_bcachefs.nvidia_x11_legacy470.lib32 (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_legacy470.lib32)
- linuxPackages_testing_bcachefs.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_vulkan_beta)
- linuxPackages_testing_bcachefs.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_vulkan_beta.bin)
- linuxPackages_testing_bcachefs.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_testing_bcachefs.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_testing_bcachefs.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_vulkan_beta_open)
- linuxPackages_testing_bcachefs.openrazer (linuxKernel.packages.linux_testing_bcachefs.openrazer)
- linuxPackages_testing_bcachefs.opensnitch-ebpf (linuxKernel.packages.linux_testing_bcachefs.opensnitch-ebpf)
- linuxPackages_testing_bcachefs.perf (linuxKernel.packages.linux_testing_bcachefs.perf)
- linuxPackages_testing_bcachefs.perf.debug (linuxKernel.packages.linux_testing_bcachefs.perf.debug)
- linuxPackages_testing_bcachefs.ply (linuxKernel.packages.linux_testing_bcachefs.ply)
- linuxPackages_testing_bcachefs.qc71_laptop (linuxKernel.packages.linux_testing_bcachefs.qc71_laptop)
- linuxPackages_testing_bcachefs.rr-zen_workaround (linuxKernel.packages.linux_testing_bcachefs.rr-zen_workaround)
- linuxPackages_testing_bcachefs.rtl8189es (linuxKernel.packages.linux_testing_bcachefs.rtl8189es)
- linuxPackages_testing_bcachefs.rtl8189fs (linuxKernel.packages.linux_testing_bcachefs.rtl8189fs)
- linuxPackages_testing_bcachefs.rtl8192eu (linuxKernel.packages.linux_testing_bcachefs.rtl8192eu)
- linuxPackages_testing_bcachefs.rtl8723ds (linuxKernel.packages.linux_testing_bcachefs.rtl8723ds)
- linuxPackages_testing_bcachefs.rtl8812au (linuxKernel.packages.linux_testing_bcachefs.rtl8812au)
- linuxPackages_testing_bcachefs.rtl8814au (linuxKernel.packages.linux_testing_bcachefs.rtl8814au)
- linuxPackages_testing_bcachefs.rtl8821au (linuxKernel.packages.linux_testing_bcachefs.rtl8821au)
- linuxPackages_testing_bcachefs.rtl8821ce (linuxKernel.packages.linux_testing_bcachefs.rtl8821ce)
- linuxPackages_testing_bcachefs.rtl88x2bu (linuxKernel.packages.linux_testing_bcachefs.rtl88x2bu)
- linuxPackages_testing_bcachefs.rtl88xxau-aircrack (linuxKernel.packages.linux_testing_bcachefs.rtl88xxau-aircrack)
- linuxPackages_testing_bcachefs.rtw88 (linuxKernel.packages.linux_testing_bcachefs.rtw88)
- linuxPackages_testing_bcachefs.sysdig (linuxKernel.packages.linux_testing_bcachefs.sysdig)
- linuxPackages_testing_bcachefs.system76 (linuxKernel.packages.linux_testing_bcachefs.system76)
- linuxPackages_testing_bcachefs.system76-io (linuxKernel.packages.linux_testing_bcachefs.system76-io)
- linuxPackages_testing_bcachefs.systemtap (linuxKernel.packages.linux_testing_bcachefs.systemtap)
- linuxPackages_testing_bcachefs.tmon (linuxKernel.packages.linux_testing_bcachefs.tmon)
- linuxPackages_testing_bcachefs.tp_smapi (linuxKernel.packages.linux_testing_bcachefs.tp_smapi)
- linuxPackages_testing_bcachefs.trelay (linuxKernel.packages.linux_testing_bcachefs.trelay)
- linuxPackages_testing_bcachefs.turbostat (linuxKernel.packages.linux_testing_bcachefs.turbostat)
- linuxPackages_testing_bcachefs.tuxedo-keyboard (linuxKernel.packages.linux_testing_bcachefs.tuxedo-keyboard)
- linuxPackages_testing_bcachefs.usbip (linuxKernel.packages.linux_testing_bcachefs.usbip)
- linuxPackages_testing_bcachefs.v4l2loopback (linuxKernel.packages.linux_testing_bcachefs.v4l2loopback)
- linuxPackages_testing_bcachefs.v4l2loopback.bin (linuxKernel.packages.linux_testing_bcachefs.v4l2loopback.bin)
- linuxPackages_testing_bcachefs.v86d (linuxKernel.packages.linux_testing_bcachefs.v86d)
- linuxPackages_testing_bcachefs.veikk-linux-driver (linuxKernel.packages.linux_testing_bcachefs.veikk-linux-driver)
- linuxPackages_testing_bcachefs.vendor-reset (linuxKernel.packages.linux_testing_bcachefs.vendor-reset)
- linuxPackages_testing_bcachefs.vhba (linuxKernel.packages.linux_testing_bcachefs.vhba)
- linuxPackages_testing_bcachefs.virtualbox (linuxKernel.packages.linux_testing_bcachefs.virtualbox)
- linuxPackages_testing_bcachefs.vmm_clock (linuxKernel.packages.linux_testing_bcachefs.vmm_clock)
- linuxPackages_testing_bcachefs.x86_energy_perf_policy (linuxKernel.packages.linux_testing_bcachefs.x86_energy_perf_policy)
- linuxPackages_testing_bcachefs.xone (linuxKernel.packages.linux_testing_bcachefs.xone)
- linuxPackages_testing_bcachefs.xpadneo (linuxKernel.packages.linux_testing_bcachefs.xpadneo)
- linuxPackages_testing_bcachefs.zenpower (linuxKernel.packages.linux_testing_bcachefs.zenpower)

Error logs:
<pre>error: builder for '/nix/store/7sp63wajc3nws8a2q1yrnfmfpqvbc6kb-apfs-0.3.3-6.5.drv' failed with exit code 2;
       last 10 log lines:
       >       |                                     FMODE_EXEC
       > /build/source/super.c:1575:21: error: 'struct super_block' has no member named 's_mode'; did you mean 's_mtd'?
       >  1575 |                 sb->s_mode = mode;
       >       |                     ^~~~~~
       >       |                     s_mtd
       > make[3]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/scripts/Makefile.build:243: /build/source/super.o] Error 1
       > make[2]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/Makefile:2032: /build/source] Error 2
       > make[1]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/Makefile:234: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/build'
       > make: *** [Makefile:17: default] Error 2
       For full logs, run 'nix log /nix/store/7sp63wajc3nws8a2q1yrnfmfpqvbc6kb-apfs-0.3.3-6.5.drv'.
error: builder for '/nix/store/sym32fiq13c5xbl3m7hsk02s38axaw46-cryptodev-linux-1.13-6.5.drv' failed with exit code 2;
       last 10 log lines:
       >       |                                   unregister_sysctl_table
       > /build/source/ioctl.c:1270:33: warning: assignment to 'struct ctl_table_header *' from 'int' makes pointer from integer without a cast [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wint-conversion-Wint-conversion8;;]
       >  1270 |         verbosity_sysctl_header = register_sysctl_table(verbosity_ctl_root);
       >       |                                 ^
       > cc1: some warnings being treated as errors
       > make[3]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/scripts/Makefile.build:243: /build/source/ioctl.o] Error 1
       > make[2]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/Makefile:2032: /build/source] Error 2
       > make[1]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/Makefile:234: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/build'
       > make: *** [Makefile:30: build] Error 2
       For full logs, run 'nix log /nix/store/sym32fiq13c5xbl3m7hsk02s38axaw46-cryptodev-linux-1.13-6.5.drv'.
error: builder for '/nix/store/m243qnzq03l5i92nzw6y86qq6fqbdja6-ddcci-driver-6.5-0.4.3.drv' failed with exit code 2;
       last 10 log lines:
       >    43 | static DEFINE_SEMAPHORE(core_lock);
       >       |        ^~~~~~~~~~~~~~~~
       > cc1: some warnings being treated as errors
       > make[4]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/scripts/Makefile.build:243: /build/source/ddcci/ddcci.o] Error 1
       > make[3]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/Makefile:2032: /build/source/ddcci] Error 2
       > make[2]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/Makefile:234: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/build'
       > make[1]: *** [Makefile:38: ddcci.ko] Error 2
       > make[1]: Leaving directory '/build/source/ddcci'
       > make: *** [Makefile:28: ddcci] Error 2
       For full logs, run 'nix log /nix/store/m243qnzq03l5i92nzw6y86qq6fqbdja6-ddcci-driver-6.5-0.4.3.drv'.
error: builder for '/nix/store/ffdrlj2k4n1analr7601r5p1804hrmwj-VirtualBox-GuestAdditions-7.0.10-6.5.drv' failed with exit code 2;
       last 10 log lines:
       >   197 |         .fb_imageblit = drm_fb_helper_sys_imageblit,
       >       |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~
       > make[4]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/scripts/Makefile.build:243: /build/install/src/vboxguest-7.0.10/vboxvideo/vbox_fb.o] Error 1
       > make[4]: *** Waiting for unfinished jobs....
       > make[3]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/Makefile:2032: /build/install/src/vboxguest-7.0.10/vboxvideo] Error 2
       > make[2]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/Makefile:234: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/build'
       > make[1]: *** [/build/install/src/vboxguest-7.0.10/vboxvideo/Makefile-footer.gmk:133: vboxvideo] Error 2
       > make[1]: Leaving directory '/build/install/src/vboxguest-7.0.10/vboxvideo'
       > make: *** [Makefile:73: vboxvideo] Error 1
       For full logs, run 'nix log /nix/store/ffdrlj2k4n1analr7601r5p1804hrmwj-VirtualBox-GuestAdditions-7.0.10-6.5.drv'.
error: builder for '/nix/store/swjy87wzgza9xs8w8c9n30wk4bp8vvgb-isgx-2.14-6.5.drv' failed with exit code 2;
       last 10 log lines:
       > /build/source/sgx_main.c: In function 'sgx_mmap':
       > /build/source/sgx_main.c:112:23: error: assignment of read-only member 'vm_flags'
       >   112 |         vma->vm_flags |= VM_PFNMAP | VM_DONTEXPAND | VM_DONTDUMP | VM_IO |
       >       |                       ^~
       > make[3]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/scripts/Makefile.build:243: /build/source/sgx_main.o] Error 1
       > make[3]: *** Waiting for unfinished jobs....
       > make[2]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/Makefile:2032: /build/source] Error 2
       > make[1]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/Makefile:234: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/build'
       > make: *** [Makefile:16: default] Error 2
       For full logs, run 'nix log /nix/store/swjy87wzgza9xs8w8c9n30wk4bp8vvgb-isgx-2.14-6.5.drv'.
error: builder for '/nix/store/c2wswnkzkvrhyi6ybhdqwy65fpcf4ylx-ipu6-drivers-unstable-2023-06-02.drv' failed with exit code 2;
       last 10 log lines:
       >       |      ^~~~~~~~~~~~~~
       >   CC [M]  /build/source/drivers/media/pci/intel/ipu6/ipu6-psys-gpc.o
       > make[5]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/scripts/Makefile.build:243: /build/source/drivers/media/pci/intel/ipu6/../ipu-psys.o] Error 1
       > make[5]: *** Waiting for unfinished jobs....
       > make[4]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/scripts/Makefile.build:480: /build/source/drivers/media/pci/intel/ipu6] Error 2
       > make[3]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/scripts/Makefile.build:480: /build/source/drivers/media/pci/intel] Error 2
       > make[2]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/Makefile:2032: /build/source] Error 2
       > make[1]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/Makefile:234: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/build'
       > make: *** [Makefile:72: all] Error 2
       For full logs, run 'nix log /nix/store/c2wswnkzkvrhyi6ybhdqwy65fpcf4ylx-ipu6-drivers-unstable-2023-06-02.drv'.
error: builder for '/nix/store/xn7rx42hd8m88fcxhka67blmg9zp7ny9-kvdo-8.2.1.6.drv' failed with exit code 2;
       last 10 log lines:
       > /nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/include/linux/blkdev.h:1481:50: note: expected 'void *' but argument is of type 'int'
       >  1481 | void blkdev_put(struct block_device *bdev, void *holder);
       >       |                                            ~~~~~~^~~~~~
       > cc1: all warnings being treated as errors
       > make[3]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/scripts/Makefile.build:243: /build/source/vdo/io-factory.o] Error 1
       > make[3]: *** Waiting for unfinished jobs....
       > make[2]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/scripts/Makefile.build:480: /build/source/vdo] Error 2
       > make[1]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/Makefile:2032: /build/source] Error 2
       > make: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/Makefile:234: __sub-make] Error 2
       > make: Leaving directory '/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/build'
       For full logs, run 'nix log /nix/store/xn7rx42hd8m88fcxhka67blmg9zp7ny9-kvdo-8.2.1.6.drv'.
error: builder for '/nix/store/3yb3mq0avar4pbspnkcrajh3ynv11w4x-mba6x_bl-unstable-2017-12-30.drv' failed with exit code 2;
       last 10 log lines:
       > /build/source/mba6x_bl.c:325:9: error: implicit declaration of function 'acpi_video_set_dmi_backlight_type'; did you mean 'acpi_video_get_backlight_type'? [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Werror=implicit-function-declaration8;;]
       >   325 |         acpi_video_set_dmi_backlight_type(acpi_backlight_vendor);
       >       |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >       |         acpi_video_get_backlight_type
       > cc1: some warnings being treated as errors
       > make[3]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/scripts/Makefile.build:243: /build/source/mba6x_bl.o] Error 1
       > make[2]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/Makefile:2032: /build/source] Error 2
       > make[1]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/Makefile:234: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/build'
       > make: *** [Makefile:8: all] Error 2
       For full logs, run 'nix log /nix/store/3yb3mq0avar4pbspnkcrajh3ynv11w4x-mba6x_bl-unstable-2017-12-30.drv'.
error: builder for '/nix/store/7zmhcayi3z4d3asjmkpb52p6h4qy71xy-mbp2018-bridge-drv-2020-01-31.drv' failed with exit code 2;
       last 10 log lines:
       >   393 |     bce_class = class_create(THIS_MODULE, "bce");
       >       |                 ^~~~~~~~~~~~
       > /nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/include/linux/device/class.h:230:29: note: declared here
       >   230 | struct class * __must_check class_create(const char *name);
       >       |                             ^~~~~~~~~~~~
       > cc1: some warnings being treated as errors
       > make[2]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/scripts/Makefile.build:243: /build/source/pci.o] Error 1
       > make[1]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/Makefile:2032: /build/source] Error 2
       > make: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/Makefile:234: __sub-make] Error 2
       > make: Leaving directory '/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/build'
       For full logs, run 'nix log /nix/store/7zmhcayi3z4d3asjmkpb52p6h4qy71xy-mbp2018-bridge-drv-2020-01-31.drv'.
error: builder for '/nix/store/cnc7p160z7m8v3ilcnysjvm8anrr2gli-prl-tools-19.0.0-54570.drv' failed with exit code 2;
       last 10 log lines:
       > /nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/include/linux/mm.h:2430:6: note: declared here
       >  2430 | long get_user_pages(unsigned long start, unsigned long nr_pages,
       >       |      ^~~~~~~~~~~~~~
       > make[4]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/scripts/Makefile.build:243: /build/prl-tools-build/kmods/prl_tg/Toolgate/Guest/Linux/prl_tg/prltg_call.o] Error 1
       > make[3]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/Makefile:2032: /build/prl-tools-build/kmods/prl_tg/Toolgate/Guest/Linux/prl_tg] Error 2
       > make[2]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/Makefile:234: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/build'
       > make[1]: *** [Makefile:44: prl_tg] Error 2
       > make[1]: Leaving directory '/build/prl-tools-build/kmods/prl_tg/Toolgate/Guest/Linux/prl_tg'
       > make: *** [Makefile.kmods:48: compile] Error 2
       For full logs, run 'nix log /nix/store/cnc7p160z7m8v3ilcnysjvm8anrr2gli-prl-tools-19.0.0-54570.drv'.
error: builder for '/nix/store/glnq27nrxwdgxdy2g1vb5ir9apqidrxy-rtl8821cu-6.5-unstable-2023-04-28.drv' failed with exit code 2;
       last 10 log lines:
       >   CC [M]  /build/source/hal/hal_intf.o
       >   CC [M]  /build/source/hal/hal_com.o
       > cc1: some warnings being treated as errors
       >   CC [M]  /build/source/hal/hal_com_phycfg.o
       > make[3]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/scripts/Makefile.build:243: /build/source/os_dep/linux/ioctl_cfg80211.o] Error 1
       > make[3]: *** Waiting for unfinished jobs....
       > make[2]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/Makefile:2032: /build/source] Error 2
       > make[1]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/Makefile:234: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/build'
       > make: *** [Makefile:2501: modules] Error 2
       For full logs, run 'nix log /nix/store/glnq27nrxwdgxdy2g1vb5ir9apqidrxy-rtl8821cu-6.5-unstable-2023-04-28.drv'.
error: builder for '/nix/store/l2w0pik8j3q4xrifvamn83dqp90yx04f-system76-acpi-module-1.0.2-6.5.drv' failed with exit code 2;
       last 10 log lines:
       > /build/source/system76_acpi.c:566:27: error: initialization of 'void (*)(struct acpi_device *)' from incompatible pointer type 'int (*)(struct acpi_device *)' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Werror=incompatible-pointer-types8;;]
       >   566 |                 .remove = system76_remove,
       >       |                           ^~~~~~~~~~~~~~~
       > /build/source/system76_acpi.c:566:27: note: (near initialization for 'system76_driver.ops.remove')
       > cc1: some warnings being treated as errors
       > make[3]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/scripts/Makefile.build:243: /build/source/system76_acpi.o] Error 1
       > make[2]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/Makefile:2032: /build/source] Error 2
       > make[1]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/Makefile:234: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/build'
       > make: *** [Makefile:5: all] Error 2
       For full logs, run 'nix log /nix/store/l2w0pik8j3q4xrifvamn83dqp90yx04f-system76-acpi-module-1.0.2-6.5.drv'.
error: builder for '/nix/store/zh877s5cp8sj5dz6lwsbak6gml2kjdg7-virtio_vmmci.drv' failed with exit code 2;
       last 10 log lines:
       > /build/source/virtio_vmmci.c:285:28: warning: assignment to 'struct ctl_table_header *' from 'int' makes pointer from integer without a cast [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wint-conversion-Wint-conversion8;;]
       >   285 |         vmmci_table_header = register_sysctl_table(&vmmci_table);
       >       |                            ^
       > cc1: some warnings being treated as errors
       > make[3]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/scripts/Makefile.build:243: /build/source/virtio_vmmci.o] Error 1
       > make[3]: *** Waiting for unfinished jobs....
       > make[2]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/Makefile:2032: /build/source] Error 2
       > make[1]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/Makefile:234: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/build'
       > make: *** [Makefile:14: module] Error 2
       For full logs, run 'nix log /nix/store/zh877s5cp8sj5dz6lwsbak6gml2kjdg7-virtio_vmmci.drv'.
error: builder for '/nix/store/kfzvdpyv7f6hjdpc0a11ggymkncavcyd-vmware-modules-17.0.0-6.5.drv' failed with exit code 2;
       last 10 log lines:
       > make[1]: *** [Makefile:117: vmmon.ko] Error 2
       > make[1]: Leaving directory '/build/source/vmmon-only'
       > make: *** [Makefile:21: vmmon-only] Error 2
       > make: *** Waiting for unfinished jobs....
       > make[3]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/Makefile:2032: /build/source/vmnet-only] Error 2
       > make[2]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/Makefile:234: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/build'
       > make[1]: *** [Makefile:117: vmnet.ko] Error 2
       > make[1]: Leaving directory '/build/source/vmnet-only'
       > make: *** [Makefile:21: vmnet-only] Error 2
       For full logs, run 'nix log /nix/store/kfzvdpyv7f6hjdpc0a11ggymkncavcyd-vmware-modules-17.0.0-6.5.drv'.
error: builder for '/nix/store/7a62c3xxrp4wc3m52y48qajb2d9jkcvj-dpdk-22.11.1-6.5.drv' failed with exit code 1;
       last 10 log lines:
       > make[2]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/scripts/Makefile.build:243: /build/dpdk-stable-22.11.1/build/kernel/linux/kni/kni_misc.o] Error 1
       > make[1]: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/Makefile:2032: /build/dpdk-stable-22.11.1/build/kernel/linux/kni] Error 2
       > make: *** [/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/source/Makefile:234: __sub-make] Error 2
       > make: Leaving directory '/nix/store/vg73f9k8mg1ll9gwbdlz5xdm89kv5zzq-linux-6.5-dev/lib/modules/6.5.0/build'
       > [3345/3346] Generating doc/api/doxygen with a custom command
       > warning: Tag 'HTML_TIMESTAMP' at line 102 of file 'doc/api/doxy-api.conf' has become obsolete.
       >          To avoid this warning please remove this line from your configuration file or upgrade it using "doxygen -u"
       > [3346/3346] Generating doc/guides/html_guides with a custom command
       > Install the sphinx ReadTheDocs theme for improved html documentation layout: https://sphinx-rtd-theme.readthedocs.io/
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/7a62c3xxrp4wc3m52y48qajb2d9jkcvj-dpdk-22.11.1-6.5.drv'.
error: builder for '/nix/store/kl08q1g3mr7hj5gg2gx2h8r7gsdqamfw-openafs-1.8.10-6.5.0.drv' failed with exit code 2;
       last 10 log lines:
       > FAILURE: make exit code 2
       > make[4]: *** [Makefile.afs:283: libafs.ko] Error 1
       > make[4]: Leaving directory '/build/openafs-1.8.10/src/libafs/MODLOAD-6.5.0-MP'
       > make[3]: *** [Makefile:188: linux_compdirs] Error 2
       > make[3]: Leaving directory '/build/openafs-1.8.10/src/libafs'
       > make[2]: *** [Makefile:463: libafs] Error 2
       > make[2]: Leaving directory '/build/openafs-1.8.10'
       > make[1]: *** [Makefile:650: build] Error 2
       > make[1]: Leaving directory '/build/openafs-1.8.10'
       > make: *** [Makefile:38: only_libafs] Error 2
       For full logs, run 'nix log /nix/store/kl08q1g3mr7hj5gg2gx2h8r7gsdqamfw-openafs-1.8.10-6.5.0.drv'.
error: 16 dependencies of derivation '/nix/store/pmmjsdbx93fihqnykzv4dn2a99am0yk9-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/75nyn6whrnpjz68piaw6y7x9wj4jkc6w-review-shell.drv' failed to build
