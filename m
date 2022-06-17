From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_zen: 5.18.1-zen1 -> 5.18.5-zen1
Date: Fri, 17 Jun 2022 01:11:09 +0000
Message-ID: <177951.c1158364998@nixpkgs.nixlore.dev>
In-Reply-To: <177951@nixpkgs.nixlore.dev>
References: <177951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177951#issuecomment-1158364998
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 177951` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  72 packages marked as broken and skipped:

- linuxKernel.packages.linux_zen.akvcam
- linuxKernel.packages.linux_zen.bbswitch
- linuxKernel.packages.linux_zen.dddvb
- linuxKernel.packages.linux_zen.dpdk
- linuxKernel.packages.linux_zen.dpdk-kmods
- linuxKernel.packages.linux_zen.ena
- linuxKernel.packages.linux_zen.facetimehd
- linuxKernel.packages.linux_zen.intel-speed-select
- linuxKernel.packages.linux_zen.ixgbevf
- linuxKernel.packages.linux_zen.kvdo
- linuxKernel.packages.linux_zen.lttng-modules
- linuxKernel.packages.linux_zen.mxu11x0
- linuxKernel.packages.linux_zen.ndiswrapper
- linuxKernel.packages.linux_zen.nvidia_x11_legacy340
- linuxKernel.packages.linux_zen.nvidiabl
- linuxKernel.packages.linux_zen.openafs
- linuxKernel.packages.linux_zen.openafs_1_8
- linuxKernel.packages.linux_zen.openafs_1_9
- linuxKernel.packages.linux_zen.phc-intel
- linuxKernel.packages.linux_zen.r8125
- linuxKernel.packages.linux_zen.r8168
- linuxKernel.packages.linux_zen.rtl8188eus-aircrack
- linuxKernel.packages.linux_zen.rtl8189es
- linuxKernel.packages.linux_zen.rtl8192eu
- linuxKernel.packages.linux_zen.rtl8723bs
- linuxKernel.packages.linux_zen.rtl8812au
- linuxKernel.packages.linux_zen.rtl8821ce
- linuxKernel.packages.linux_zen.rtl88xxau-aircrack
- linuxKernel.packages.linux_zen.sch_cake
- linuxKernel.packages.linux_zen.tbs
- linuxKernel.packages.linux_zen.virtualboxGuestAdditions
- linuxKernel.packages.linux_zen.vmware
- linuxKernel.packages.linux_zen.xmm7360-pci
- linuxKernel.packages.linux_zen.zfs
- linuxKernel.packages.linux_zen.zfsStable
- linuxKernel.packages.linux_zen.zfsUnstable
- linuxPackages_zen.akvcam
- linuxPackages_zen.bbswitch
- linuxPackages_zen.dddvb
- linuxPackages_zen.dpdk
- linuxPackages_zen.dpdk-kmods
- linuxPackages_zen.ena
- linuxPackages_zen.facetimehd
- linuxPackages_zen.intel-speed-select
- linuxPackages_zen.ixgbevf
- linuxPackages_zen.kvdo
- linuxPackages_zen.lttng-modules
- linuxPackages_zen.mxu11x0
- linuxPackages_zen.ndiswrapper
- linuxPackages_zen.nvidia_x11_legacy340
- linuxPackages_zen.nvidiabl
- linuxPackages_zen.openafs
- linuxPackages_zen.openafs_1_8
- linuxPackages_zen.openafs_1_9
- linuxPackages_zen.phc-intel
- linuxPackages_zen.r8125
- linuxPackages_zen.r8168
- linuxPackages_zen.rtl8188eus-aircrack
- linuxPackages_zen.rtl8189es
- linuxPackages_zen.rtl8192eu
- linuxPackages_zen.rtl8723bs
- linuxPackages_zen.rtl8812au
- linuxPackages_zen.rtl8821ce
- linuxPackages_zen.rtl88xxau-aircrack
- linuxPackages_zen.sch_cake
- linuxPackages_zen.tbs
- linuxPackages_zen.virtualboxGuestAdditions
- linuxPackages_zen.vmware
- linuxPackages_zen.xmm7360-pci
- linuxPackages_zen.zfs
- linuxPackages_zen.zfsStable
- linuxPackages_zen.zfsUnstable

  4 packages failed to build:

- linuxPackages_zen.evdi (linuxKernel.packages.linux_zen.evdi)
- linuxPackages_zen.mwprocapture (linuxKernel.packages.linux_zen.mwprocapture)
- linuxPackages_zen.nvidia_x11_legacy390 (linuxKernel.packages.linux_zen.nvidia_x11_legacy390)
- linuxPackages_zen.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta)

  60 packages built:

- linuxPackages_zen.kernel (linuxKernel.kernels.linux_zen)
- linuxPackages_zen.acpi_call (linuxKernel.packages.linux_zen.acpi_call)
- linuxPackages_zen.apfs (linuxKernel.packages.linux_zen.apfs)
- linuxPackages_zen.asus-ec-sensors (linuxKernel.packages.linux_zen.asus-ec-sensors)
- linuxPackages_zen.asus-wmi-sensors (linuxKernel.packages.linux_zen.asus-wmi-sensors)
- linuxPackages_zen.batman_adv (linuxKernel.packages.linux_zen.batman_adv)
- linuxPackages_zen.broadcom_sta (linuxKernel.packages.linux_zen.broadcom_sta)
- linuxPackages_zen.can-isotp (linuxKernel.packages.linux_zen.can-isotp)
- linuxPackages_zen.chipsec (linuxKernel.packages.linux_zen.chipsec)
- linuxPackages_zen.cpupower (linuxKernel.packages.linux_zen.cpupower)
- linuxPackages_zen.cryptodev (linuxKernel.packages.linux_zen.cryptodev)
- linuxPackages_zen.ddcci-driver (linuxKernel.packages.linux_zen.ddcci-driver)
- linuxPackages_zen.digimend (linuxKernel.packages.linux_zen.digimend)
- linuxPackages_zen.fwts-efi-runtime (linuxKernel.packages.linux_zen.fwts-efi-runtime)
- linuxPackages_zen.gcadapter-oc-kmod (linuxKernel.packages.linux_zen.gcadapter-oc-kmod)
- linuxPackages_zen.hid-nintendo (linuxKernel.packages.linux_zen.hid-nintendo)
- linuxPackages_zen.hyperv-daemons (linuxKernel.packages.linux_zen.hyperv-daemons)
- linuxPackages_zen.isgx (linuxKernel.packages.linux_zen.isgx)
- linuxPackages_zen.it87 (linuxKernel.packages.linux_zen.it87)
- linuxPackages_zen.jool (linuxKernel.packages.linux_zen.jool)
- linuxPackages_zen.kvmfr (linuxKernel.packages.linux_zen.kvmfr)
- linuxPackages_zen.liquidtux (linuxKernel.packages.linux_zen.liquidtux)
- linuxPackages_zen.mba6x_bl (linuxKernel.packages.linux_zen.mba6x_bl)
- linuxPackages_zen.mbp2018-bridge-drv (linuxKernel.packages.linux_zen.mbp2018-bridge-drv)
- linuxPackages_zen.netatop (linuxKernel.packages.linux_zen.netatop)
- linuxPackages_zen.new-lg4ff (linuxKernel.packages.linux_zen.new-lg4ff)
- linuxPackages_zen.nvidia_x11 (linuxKernel.packages.linux_zen.nvidia_x11)
- linuxPackages_zen.nvidia_x11_beta (linuxKernel.packages.linux_zen.nvidia_x11_beta)
- linuxPackages_zen.nvidia_x11_legacy470 (linuxKernel.packages.linux_zen.nvidia_x11_legacy470)
- linuxPackages_zen.openrazer (linuxKernel.packages.linux_zen.openrazer)
- linuxPackages_zen.perf (linuxKernel.packages.linux_zen.perf)
- linuxPackages_zen.ply (linuxKernel.packages.linux_zen.ply)
- linuxPackages_zen.rr-zen_workaround (linuxKernel.packages.linux_zen.rr-zen_workaround)
- linuxPackages_zen.rtl8814au (linuxKernel.packages.linux_zen.rtl8814au)
- linuxPackages_zen.rtl8821au (linuxKernel.packages.linux_zen.rtl8821au)
- linuxPackages_zen.rtl8821cu (linuxKernel.packages.linux_zen.rtl8821cu)
- linuxPackages_zen.rtl88x2bu (linuxKernel.packages.linux_zen.rtl88x2bu)
- linuxPackages_zen.rtw88 (linuxPackages_zen.rtlwifi_new)
- linuxPackages_zen.sysdig (linuxKernel.packages.linux_zen.sysdig)
- linuxPackages_zen.system76 (linuxKernel.packages.linux_zen.system76)
- linuxPackages_zen.system76-acpi (linuxKernel.packages.linux_zen.system76-acpi)
- linuxPackages_zen.system76-io (linuxKernel.packages.linux_zen.system76-io)
- linuxPackages_zen.systemtap (linuxKernel.packages.linux_zen.systemtap)
- linuxPackages_zen.tmon (linuxKernel.packages.linux_zen.tmon)
- linuxPackages_zen.tp_smapi (linuxKernel.packages.linux_zen.tp_smapi)
- linuxPackages_zen.turbostat (linuxKernel.packages.linux_zen.turbostat)
- linuxPackages_zen.tuxedo-keyboard (linuxKernel.packages.linux_zen.tuxedo-keyboard)
- linuxPackages_zen.usbip (linuxKernel.packages.linux_zen.usbip)
- linuxPackages_zen.v4l2loopback (linuxKernel.packages.linux_zen.v4l2loopback)
- linuxPackages_zen.v86d (linuxKernel.packages.linux_zen.v86d)
- linuxPackages_zen.veikk-linux-driver (linuxKernel.packages.linux_zen.veikk-linux-driver)
- linuxPackages_zen.vendor-reset (linuxKernel.packages.linux_zen.vendor-reset)
- linuxPackages_zen.vhba (linuxKernel.packages.linux_zen.vhba)
- linuxPackages_zen.virtio_vmmci (linuxKernel.packages.linux_zen.virtio_vmmci)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- linuxPackages_zen.vmm_clock (linuxKernel.packages.linux_zen.vmm_clock)
- linuxPackages_zen.x86_energy_perf_policy (linuxKernel.packages.linux_zen.x86_energy_perf_policy)
- linuxPackages_zen.xone (linuxKernel.packages.linux_zen.xone)
- linuxPackages_zen.xpadneo (linuxKernel.packages.linux_zen.xpadneo)
- linuxPackages_zen.zenpower (linuxKernel.packages.linux_zen.zenpower)
