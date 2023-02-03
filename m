From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_testing_bcachefs: 6.1.9-unstable-2022-12-29 -> 6.1.3-unstable-2023-02-01
Date: Fri, 03 Feb 2023 00:46:25 +0000
Message-ID: <214265.c1414561871@nixpkgs.nixlore.dev>
In-Reply-To: <214265@nixpkgs.nixlore.dev>
References: <214265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214265#issuecomment-1414561871
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 214265` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  38 packages marked as broken and skipped:

- linuxKernel.packages.linux_testing_bcachefs.akvcam
- linuxKernel.packages.linux_testing_bcachefs.can-isotp
- linuxKernel.packages.linux_testing_bcachefs.intel-speed-select
- linuxKernel.packages.linux_testing_bcachefs.ixgbevf
- linuxKernel.packages.linux_testing_bcachefs.kvdo
- linuxKernel.packages.linux_testing_bcachefs.lkrg
- linuxKernel.packages.linux_testing_bcachefs.mwprocapture
- linuxKernel.packages.linux_testing_bcachefs.mxu11x0
- linuxKernel.packages.linux_testing_bcachefs.ndiswrapper
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_legacy340
- linuxKernel.packages.linux_testing_bcachefs.nvidiabl
- linuxKernel.packages.linux_testing_bcachefs.phc-intel
- linuxKernel.packages.linux_testing_bcachefs.r8125
- linuxKernel.packages.linux_testing_bcachefs.r8168
- linuxKernel.packages.linux_testing_bcachefs.rtl8188eus-aircrack
- linuxKernel.packages.linux_testing_bcachefs.rtl8192eu
- linuxKernel.packages.linux_testing_bcachefs.rtl8723bs
- linuxKernel.packages.linux_testing_bcachefs.sch_cake
- linuxKernel.packages.linux_testing_bcachefs.tbs
- linuxPackages_testing_bcachefs.akvcam
- linuxPackages_testing_bcachefs.can-isotp
- linuxPackages_testing_bcachefs.intel-speed-select
- linuxPackages_testing_bcachefs.ixgbevf
- linuxPackages_testing_bcachefs.kvdo
- linuxPackages_testing_bcachefs.lkrg
- linuxPackages_testing_bcachefs.mwprocapture
- linuxPackages_testing_bcachefs.mxu11x0
- linuxPackages_testing_bcachefs.ndiswrapper
- linuxPackages_testing_bcachefs.nvidia_x11_legacy340
- linuxPackages_testing_bcachefs.nvidiabl
- linuxPackages_testing_bcachefs.phc-intel
- linuxPackages_testing_bcachefs.r8125
- linuxPackages_testing_bcachefs.r8168
- linuxPackages_testing_bcachefs.rtl8188eus-aircrack
- linuxPackages_testing_bcachefs.rtl8192eu
- linuxPackages_testing_bcachefs.rtl8723bs
- linuxPackages_testing_bcachefs.sch_cake
- linuxPackages_testing_bcachefs.tbs

  12 packages failed to build:

- linuxPackages_testing_bcachefs.ena (linuxKernel.packages.linux_testing_bcachefs.ena)
- linuxPackages_testing_bcachefs.evdi (linuxKernel.packages.linux_testing_bcachefs.evdi)
- linuxPackages_testing_bcachefs.lttng-modules (linuxKernel.packages.linux_testing_bcachefs.lttng-modules)
- linuxPackages_testing_bcachefs.mba6x_bl (linuxKernel.packages.linux_testing_bcachefs.mba6x_bl)
- linuxPackages_testing_bcachefs.openafs (linuxKernel.packages.linux_testing_bcachefs.openafs ,linuxPackages_testing_bcachefs.openafs_1_8)
- linuxPackages_testing_bcachefs.prl-tools (linuxKernel.packages.linux_testing_bcachefs.prl-tools)
- linuxPackages_testing_bcachefs.rtl8723ds (linuxKernel.packages.linux_testing_bcachefs.rtl8723ds)
- linuxPackages_testing_bcachefs.rtl8812au (linuxKernel.packages.linux_testing_bcachefs.rtl8812au)
- linuxPackages_testing_bcachefs.rtl8821ce (linuxKernel.packages.linux_testing_bcachefs.rtl8821ce)
- linuxPackages_testing_bcachefs.virtualboxGuestAdditions (linuxKernel.packages.linux_testing_bcachefs.virtualboxGuestAdditions)
- linuxPackages_testing_bcachefs.zfs (linuxKernel.packages.linux_testing_bcachefs.zfs ,linuxPackages_testing_bcachefs.zfsStable)
- linuxPackages_testing_bcachefs.zfsUnstable (linuxKernel.packages.linux_testing_bcachefs.zfsUnstable)

  75 packages built:

- bcachefs-tools
- linux_testing_bcachefs (linuxPackages_testing_bcachefs.kernel)
- linuxPackages_testing_bcachefs.acpi_call (linuxKernel.packages.linux_testing_bcachefs.acpi_call)
- linuxPackages_testing_bcachefs.apfs (linuxKernel.packages.linux_testing_bcachefs.apfs)
- linuxPackages_testing_bcachefs.asus-ec-sensors (linuxKernel.packages.linux_testing_bcachefs.asus-ec-sensors)
- linuxPackages_testing_bcachefs.asus-wmi-sensors (linuxKernel.packages.linux_testing_bcachefs.asus-wmi-sensors)
- linuxPackages_testing_bcachefs.ax99100 (linuxKernel.packages.linux_testing_bcachefs.ax99100)
- linuxPackages_testing_bcachefs.batman_adv (linuxKernel.packages.linux_testing_bcachefs.batman_adv)
- linuxPackages_testing_bcachefs.bbswitch (linuxKernel.packages.linux_testing_bcachefs.bbswitch)
- linuxPackages_testing_bcachefs.broadcom_sta (linuxKernel.packages.linux_testing_bcachefs.broadcom_sta)
- linuxPackages_testing_bcachefs.chipsec (linuxKernel.packages.linux_testing_bcachefs.chipsec)
- linuxPackages_testing_bcachefs.cpupower (linuxKernel.packages.linux_testing_bcachefs.cpupower)
- linuxPackages_testing_bcachefs.cryptodev (linuxKernel.packages.linux_testing_bcachefs.cryptodev)
- linuxPackages_testing_bcachefs.ddcci-driver (linuxKernel.packages.linux_testing_bcachefs.ddcci-driver)
- linuxPackages_testing_bcachefs.dddvb (linuxKernel.packages.linux_testing_bcachefs.dddvb)
- linuxPackages_testing_bcachefs.digimend (linuxKernel.packages.linux_testing_bcachefs.digimend)
- linuxPackages_testing_bcachefs.dpdk (linuxKernel.packages.linux_testing_bcachefs.dpdk)
- linuxPackages_testing_bcachefs.dpdk-kmods (linuxKernel.packages.linux_testing_bcachefs.dpdk-kmods)
- linuxPackages_testing_bcachefs.facetimehd (linuxKernel.packages.linux_testing_bcachefs.facetimehd)
- linuxPackages_testing_bcachefs.fwts-efi-runtime (linuxKernel.packages.linux_testing_bcachefs.fwts-efi-runtime)
- linuxPackages_testing_bcachefs.gcadapter-oc-kmod (linuxKernel.packages.linux_testing_bcachefs.gcadapter-oc-kmod)
- linuxPackages_testing_bcachefs.hid-ite8291r3 (linuxKernel.packages.linux_testing_bcachefs.hid-ite8291r3)
- linuxPackages_testing_bcachefs.hid-nintendo (linuxKernel.packages.linux_testing_bcachefs.hid-nintendo)
- linuxPackages_testing_bcachefs.hyperv-daemons (linuxKernel.packages.linux_testing_bcachefs.hyperv-daemons)
- linuxPackages_testing_bcachefs.isgx (linuxKernel.packages.linux_testing_bcachefs.isgx)
- linuxPackages_testing_bcachefs.it87 (linuxKernel.packages.linux_testing_bcachefs.it87)
- linuxPackages_testing_bcachefs.ithc (linuxKernel.packages.linux_testing_bcachefs.ithc)
- linuxPackages_testing_bcachefs.jool (linuxKernel.packages.linux_testing_bcachefs.jool)
- linuxPackages_testing_bcachefs.kvmfr (linuxKernel.packages.linux_testing_bcachefs.kvmfr)
- linuxPackages_testing_bcachefs.liquidtux (linuxKernel.packages.linux_testing_bcachefs.liquidtux)
- linuxPackages_testing_bcachefs.mbp2018-bridge-drv (linuxKernel.packages.linux_testing_bcachefs.mbp2018-bridge-drv)
- linuxPackages_testing_bcachefs.netatop (linuxKernel.packages.linux_testing_bcachefs.netatop)
- linuxPackages_testing_bcachefs.new-lg4ff (linuxKernel.packages.linux_testing_bcachefs.new-lg4ff)
- linuxPackages_testing_bcachefs.nvidia_x11 (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11 ,linuxPackages_testing_bcachefs.nvidia_x11_beta ,linuxPackages_testing_bcachefs.nvidia_x11_production)
- linuxPackages_testing_bcachefs.nvidia_x11_beta_open (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_beta_open ,linuxPackages_testing_bcachefs.nvidia_x11_production_open ,linuxPackages_testing_bcachefs.nvidia_x11_stable_open)
- linuxPackages_testing_bcachefs.nvidia_x11_legacy390 (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_legacy390)
- linuxPackages_testing_bcachefs.nvidia_x11_legacy470 (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_legacy470)
- linuxPackages_testing_bcachefs.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_vulkan_beta)
- linuxPackages_testing_bcachefs.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_vulkan_beta_open)
- linuxPackages_testing_bcachefs.openrazer (linuxKernel.packages.linux_testing_bcachefs.openrazer)
- linuxPackages_testing_bcachefs.perf (linuxKernel.packages.linux_testing_bcachefs.perf)
- linuxPackages_testing_bcachefs.ply (linuxKernel.packages.linux_testing_bcachefs.ply)
- linuxPackages_testing_bcachefs.qc71_laptop (linuxKernel.packages.linux_testing_bcachefs.qc71_laptop)
- linuxPackages_testing_bcachefs.rr-zen_workaround (linuxKernel.packages.linux_testing_bcachefs.rr-zen_workaround)
- linuxPackages_testing_bcachefs.rtl8189es (linuxKernel.packages.linux_testing_bcachefs.rtl8189es)
- linuxPackages_testing_bcachefs.rtl8189fs (linuxKernel.packages.linux_testing_bcachefs.rtl8189fs)
- linuxPackages_testing_bcachefs.rtl8814au (linuxKernel.packages.linux_testing_bcachefs.rtl8814au)
- linuxPackages_testing_bcachefs.rtl8821au (linuxKernel.packages.linux_testing_bcachefs.rtl8821au)
- linuxPackages_testing_bcachefs.rtl8821cu (linuxKernel.packages.linux_testing_bcachefs.rtl8821cu)
- linuxPackages_testing_bcachefs.rtl88x2bu (linuxKernel.packages.linux_testing_bcachefs.rtl88x2bu)
- linuxPackages_testing_bcachefs.rtl88xxau-aircrack (linuxKernel.packages.linux_testing_bcachefs.rtl88xxau-aircrack)
- linuxPackages_testing_bcachefs.rtw88 (linuxPackages_testing_bcachefs.rtlwifi_new)
- linuxPackages_testing_bcachefs.sysdig (linuxKernel.packages.linux_testing_bcachefs.sysdig)
- linuxPackages_testing_bcachefs.system76 (linuxKernel.packages.linux_testing_bcachefs.system76)
- linuxPackages_testing_bcachefs.system76-acpi (linuxKernel.packages.linux_testing_bcachefs.system76-acpi)
- linuxPackages_testing_bcachefs.system76-io (linuxKernel.packages.linux_testing_bcachefs.system76-io)
- linuxPackages_testing_bcachefs.systemtap (linuxKernel.packages.linux_testing_bcachefs.systemtap)
- linuxPackages_testing_bcachefs.tmon (linuxKernel.packages.linux_testing_bcachefs.tmon)
- linuxPackages_testing_bcachefs.tp_smapi (linuxKernel.packages.linux_testing_bcachefs.tp_smapi)
- linuxPackages_testing_bcachefs.turbostat (linuxKernel.packages.linux_testing_bcachefs.turbostat)
- linuxPackages_testing_bcachefs.tuxedo-keyboard (linuxKernel.packages.linux_testing_bcachefs.tuxedo-keyboard)
- linuxPackages_testing_bcachefs.usbip (linuxKernel.packages.linux_testing_bcachefs.usbip)
- linuxPackages_testing_bcachefs.v4l2loopback (linuxKernel.packages.linux_testing_bcachefs.v4l2loopback)
- linuxPackages_testing_bcachefs.v86d (linuxKernel.packages.linux_testing_bcachefs.v86d)
- linuxPackages_testing_bcachefs.veikk-linux-driver (linuxKernel.packages.linux_testing_bcachefs.veikk-linux-driver)
- linuxPackages_testing_bcachefs.vendor-reset (linuxKernel.packages.linux_testing_bcachefs.vendor-reset)
- linuxPackages_testing_bcachefs.vhba (linuxKernel.packages.linux_testing_bcachefs.vhba)
- linuxPackages_testing_bcachefs.virtio_vmmci (linuxKernel.packages.linux_testing_bcachefs.virtio_vmmci)
- linuxPackages_testing_bcachefs.virtualbox (linuxKernel.packages.linux_testing_bcachefs.virtualbox)
- linuxPackages_testing_bcachefs.vmm_clock (linuxKernel.packages.linux_testing_bcachefs.vmm_clock)
- linuxPackages_testing_bcachefs.vmware (linuxKernel.packages.linux_testing_bcachefs.vmware)
- linuxPackages_testing_bcachefs.x86_energy_perf_policy (linuxKernel.packages.linux_testing_bcachefs.x86_energy_perf_policy)
- linuxPackages_testing_bcachefs.xone (linuxKernel.packages.linux_testing_bcachefs.xone)
- linuxPackages_testing_bcachefs.xpadneo (linuxKernel.packages.linux_testing_bcachefs.xpadneo)
- linuxPackages_testing_bcachefs.zenpower (linuxKernel.packages.linux_testing_bcachefs.zenpower)
