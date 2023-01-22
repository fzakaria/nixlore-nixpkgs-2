From: "Pheoxy" <Pheoxy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod_lts: 5.15.84 -> 5.15.89, linux_xanmod_main: 6.1.3 -> 6.1.7
Date: Sun, 22 Jan 2023 09:21:52 +0000
Message-ID: <211902.c1399437859@nixpkgs.nixlore.dev>
In-Reply-To: <211902@nixpkgs.nixlore.dev>
References: <211902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211902#issuecomment-1399437859
X-GitHub-Login: Pheoxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 211902` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  18 packages marked as broken and skipped:

- linuxKernel.packages.linux_xanmod.ixgbevf
- linuxKernel.packages.linux_xanmod.mxu11x0
- linuxKernel.packages.linux_xanmod.ndiswrapper
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy340
- linuxKernel.packages.linux_xanmod.phc-intel
- linuxKernel.packages.linux_xanmod.r8125
- linuxKernel.packages.linux_xanmod.rtl8723bs
- linuxKernel.packages.linux_xanmod.sch_cake
- linuxKernel.packages.linux_xanmod.tbs
- linuxPackages_xanmod.ixgbevf
- linuxPackages_xanmod.mxu11x0
- linuxPackages_xanmod.ndiswrapper
- linuxPackages_xanmod.nvidia_x11_legacy340
- linuxPackages_xanmod.phc-intel
- linuxPackages_xanmod.r8125
- linuxPackages_xanmod.rtl8723bs
- linuxPackages_xanmod.sch_cake
- linuxPackages_xanmod.tbs

  2 packages failed to build:

- linuxPackages_xanmod.lttng-modules (linuxKernel.packages.linux_xanmod.lttng-modules)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta)

  95 packages built:

- linux_xanmod (linuxPackages_xanmod.kernel)
- linuxPackages_xanmod.acpi_call (linuxKernel.packages.linux_xanmod.acpi_call)
- linuxPackages_xanmod.akvcam (linuxKernel.packages.linux_xanmod.akvcam)
- linuxPackages_xanmod.apfs (linuxKernel.packages.linux_xanmod.apfs)
- linuxPackages_xanmod.asus-ec-sensors (linuxKernel.packages.linux_xanmod.asus-ec-sensors)
- linuxPackages_xanmod.asus-wmi-sensors (linuxKernel.packages.linux_xanmod.asus-wmi-sensors)
- linuxPackages_xanmod.ax99100 (linuxKernel.packages.linux_xanmod.ax99100)
- linuxPackages_xanmod.batman_adv (linuxKernel.packages.linux_xanmod.batman_adv)
- linuxPackages_xanmod.bbswitch (linuxKernel.packages.linux_xanmod.bbswitch)
- linuxPackages_xanmod.broadcom_sta (linuxKernel.packages.linux_xanmod.broadcom_sta)
- linuxPackages_xanmod.can-isotp (linuxKernel.packages.linux_xanmod.can-isotp)
- linuxPackages_xanmod.chipsec (linuxKernel.packages.linux_xanmod.chipsec)
- linuxPackages_xanmod.cpupower (linuxKernel.packages.linux_xanmod.cpupower)
- linuxPackages_xanmod.cryptodev (linuxKernel.packages.linux_xanmod.cryptodev)
- linuxPackages_xanmod.ddcci-driver (linuxKernel.packages.linux_xanmod.ddcci-driver)
- linuxPackages_xanmod.dddvb (linuxKernel.packages.linux_xanmod.dddvb)
- linuxPackages_xanmod.digimend (linuxKernel.packages.linux_xanmod.digimend)
- linuxPackages_xanmod.dpdk (linuxKernel.packages.linux_xanmod.dpdk)
- linuxPackages_xanmod.dpdk-kmods (linuxKernel.packages.linux_xanmod.dpdk-kmods)
- linuxPackages_xanmod.ena (linuxKernel.packages.linux_xanmod.ena)
- linuxPackages_xanmod.evdi (linuxKernel.packages.linux_xanmod.evdi)
- linuxPackages_xanmod.facetimehd (linuxKernel.packages.linux_xanmod.facetimehd)
- linuxPackages_xanmod.fwts-efi-runtime (linuxKernel.packages.linux_xanmod.fwts-efi-runtime)
- linuxPackages_xanmod.gcadapter-oc-kmod (linuxKernel.packages.linux_xanmod.gcadapter-oc-kmod)
- linuxPackages_xanmod.hid-ite8291r3 (linuxKernel.packages.linux_xanmod.hid-ite8291r3)
- linuxPackages_xanmod.hid-nintendo (linuxKernel.packages.linux_xanmod.hid-nintendo)
- linuxPackages_xanmod.hyperv-daemons (linuxKernel.packages.linux_xanmod.hyperv-daemons)
- linuxPackages_xanmod.intel-speed-select (linuxKernel.packages.linux_xanmod.intel-speed-select)
- linuxPackages_xanmod.isgx (linuxKernel.packages.linux_xanmod.isgx)
- linuxPackages_xanmod.it87 (linuxKernel.packages.linux_xanmod.it87)
- linuxPackages_xanmod.ithc (linuxKernel.packages.linux_xanmod.ithc)
- linuxPackages_xanmod.jool (linuxKernel.packages.linux_xanmod.jool)
- linuxPackages_xanmod.kvdo (linuxKernel.packages.linux_xanmod.kvdo)
- linuxPackages_xanmod.kvmfr (linuxKernel.packages.linux_xanmod.kvmfr)
- linuxPackages_xanmod.liquidtux (linuxKernel.packages.linux_xanmod.liquidtux)
- linuxPackages_xanmod.lkrg (linuxKernel.packages.linux_xanmod.lkrg)
- linuxPackages_xanmod.mba6x_bl (linuxKernel.packages.linux_xanmod.mba6x_bl)
- linuxPackages_xanmod.mbp2018-bridge-drv (linuxKernel.packages.linux_xanmod.mbp2018-bridge-drv)
- linuxPackages_xanmod.mwprocapture (linuxKernel.packages.linux_xanmod.mwprocapture)
- linuxPackages_xanmod.netatop (linuxKernel.packages.linux_xanmod.netatop)
- linuxPackages_xanmod.new-lg4ff (linuxKernel.packages.linux_xanmod.new-lg4ff)
- linuxPackages_xanmod.nvidia_x11 (linuxKernel.packages.linux_xanmod.nvidia_x11 ,linuxPackages_xanmod.nvidia_x11_beta ,linuxPackages_xanmod.nvidia_x11_production)
- linuxPackages_xanmod.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod.nvidia_x11_beta_open ,linuxPackages_xanmod.nvidia_x11_production_open ,linuxPackages_xanmod.nvidia_x11_stable_open)
- linuxPackages_xanmod.nvidia_x11_legacy390 (linuxKernel.packages.linux_xanmod.nvidia_x11_legacy390)
- linuxPackages_xanmod.nvidia_x11_legacy470 (linuxKernel.packages.linux_xanmod.nvidia_x11_legacy470)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta_open)
- linuxPackages_xanmod.nvidiabl (linuxKernel.packages.linux_xanmod.nvidiabl)
- linuxPackages_xanmod.openafs (linuxKernel.packages.linux_xanmod.openafs ,linuxPackages_xanmod.openafs_1_8)
- linuxPackages_xanmod.openrazer (linuxKernel.packages.linux_xanmod.openrazer)
- linuxPackages_xanmod.perf (linuxKernel.packages.linux_xanmod.perf)
- linuxPackages_xanmod.ply (linuxKernel.packages.linux_xanmod.ply)
- linuxPackages_xanmod.prl-tools (linuxKernel.packages.linux_xanmod.prl-tools)
- linuxPackages_xanmod.qc71_laptop (linuxKernel.packages.linux_xanmod.qc71_laptop)
- linuxPackages_xanmod.r8168 (linuxKernel.packages.linux_xanmod.r8168)
- linuxPackages_xanmod.rr-zen_workaround (linuxKernel.packages.linux_xanmod.rr-zen_workaround)
- linuxPackages_xanmod.rtl8188eus-aircrack (linuxKernel.packages.linux_xanmod.rtl8188eus-aircrack)
- linuxPackages_xanmod.rtl8189es (linuxKernel.packages.linux_xanmod.rtl8189es)
- linuxPackages_xanmod.rtl8189fs (linuxKernel.packages.linux_xanmod.rtl8189fs)
- linuxPackages_xanmod.rtl8192eu (linuxKernel.packages.linux_xanmod.rtl8192eu)
- linuxPackages_xanmod.rtl8723ds (linuxKernel.packages.linux_xanmod.rtl8723ds)
- linuxPackages_xanmod.rtl8812au (linuxKernel.packages.linux_xanmod.rtl8812au)
- linuxPackages_xanmod.rtl8814au (linuxKernel.packages.linux_xanmod.rtl8814au)
- linuxPackages_xanmod.rtl8821au (linuxKernel.packages.linux_xanmod.rtl8821au)
- linuxPackages_xanmod.rtl8821ce (linuxKernel.packages.linux_xanmod.rtl8821ce)
- linuxPackages_xanmod.rtl8821cu (linuxKernel.packages.linux_xanmod.rtl8821cu)
- linuxPackages_xanmod.rtl88x2bu (linuxKernel.packages.linux_xanmod.rtl88x2bu)
- linuxPackages_xanmod.rtl88xxau-aircrack (linuxKernel.packages.linux_xanmod.rtl88xxau-aircrack)
- linuxPackages_xanmod.rtw88 (linuxPackages_xanmod.rtlwifi_new)
- linuxPackages_xanmod.rtw89 (linuxKernel.packages.linux_xanmod.rtw89)
- linuxPackages_xanmod.sysdig (linuxKernel.packages.linux_xanmod.sysdig)
- linuxPackages_xanmod.system76 (linuxKernel.packages.linux_xanmod.system76)
- linuxPackages_xanmod.system76-acpi (linuxKernel.packages.linux_xanmod.system76-acpi)
- linuxPackages_xanmod.system76-io (linuxKernel.packages.linux_xanmod.system76-io)
- linuxPackages_xanmod.systemtap (linuxKernel.packages.linux_xanmod.systemtap)
- linuxPackages_xanmod.tmon (linuxKernel.packages.linux_xanmod.tmon)
- linuxPackages_xanmod.tp_smapi (linuxKernel.packages.linux_xanmod.tp_smapi)
- linuxPackages_xanmod.turbostat (linuxKernel.packages.linux_xanmod.turbostat)
- linuxPackages_xanmod.tuxedo-keyboard (linuxKernel.packages.linux_xanmod.tuxedo-keyboard)
- linuxPackages_xanmod.usbip (linuxKernel.packages.linux_xanmod.usbip)
- linuxPackages_xanmod.v4l2loopback (linuxKernel.packages.linux_xanmod.v4l2loopback)
- linuxPackages_xanmod.v86d (linuxKernel.packages.linux_xanmod.v86d)
- linuxPackages_xanmod.veikk-linux-driver (linuxKernel.packages.linux_xanmod.veikk-linux-driver)
- linuxPackages_xanmod.vendor-reset (linuxKernel.packages.linux_xanmod.vendor-reset)
- linuxPackages_xanmod.vhba (linuxKernel.packages.linux_xanmod.vhba)
- linuxPackages_xanmod.virtio_vmmci (linuxKernel.packages.linux_xanmod.virtio_vmmci)
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- linuxPackages_xanmod.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod.virtualboxGuestAdditions)
- linuxPackages_xanmod.vmm_clock (linuxKernel.packages.linux_xanmod.vmm_clock)
- linuxPackages_xanmod.vmware (linuxKernel.packages.linux_xanmod.vmware)
- linuxPackages_xanmod.x86_energy_perf_policy (linuxKernel.packages.linux_xanmod.x86_energy_perf_policy)
- linuxPackages_xanmod.xone (linuxKernel.packages.linux_xanmod.xone)
- linuxPackages_xanmod.xpadneo (linuxKernel.packages.linux_xanmod.xpadneo)
- linuxPackages_xanmod.zenpower (linuxKernel.packages.linux_xanmod.zenpower)
- linuxPackages_xanmod.zfs (linuxKernel.packages.linux_xanmod.zfs ,linuxPackages_xanmod.zfsStable)
- linuxPackages_xanmod.zfsUnstable (linuxKernel.packages.linux_xanmod.zfsUnstable)
