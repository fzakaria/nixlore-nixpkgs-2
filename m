From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_xanmod: 5.14.16 -> 5.15.2
Date: Wed, 17 Nov 2021 05:28:01 +0000
Message-ID: <146304.c971204232@nixpkgs.nixlore.dev>
In-Reply-To: <146304@nixpkgs.nixlore.dev>
References: <146304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146304#issuecomment-971204232
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 146304` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  42 packages marked as broken and skipped:

- linuxKernel.packages.linux_xanmod.anbox
- linuxKernel.packages.linux_xanmod.ddcci-driver
- linuxKernel.packages.linux_xanmod.ena
- linuxKernel.packages.linux_xanmod.evdi
- linuxKernel.packages.linux_xanmod.ixgbevf
- linuxKernel.packages.linux_xanmod.mxu11x0
- linuxKernel.packages.linux_xanmod.ndiswrapper
- linuxKernel.packages.linux_xanmod.openafs_1_9
- linuxKernel.packages.linux_xanmod.phc-intel
- linuxKernel.packages.linux_xanmod.r8125
- linuxKernel.packages.linux_xanmod.rtl8188eus-aircrack
- linuxKernel.packages.linux_xanmod.rtl8723bs
- linuxKernel.packages.linux_xanmod.rtl8812au
- linuxKernel.packages.linux_xanmod.rtlwifi_new
- linuxKernel.packages.linux_xanmod.rtw88
- linuxKernel.packages.linux_xanmod.sch_cake
- linuxKernel.packages.linux_xanmod.tbs
- linuxKernel.packages.linux_xanmod.xmm7360-pci
- linuxKernel.packages.linux_xanmod.zfs
- linuxKernel.packages.linux_xanmod.zfsStable
- linuxKernel.packages.linux_xanmod.zfsUnstable
- linuxPackages_xanmod.anbox
- linuxPackages_xanmod.ddcci-driver
- linuxPackages_xanmod.ena
- linuxPackages_xanmod.evdi
- linuxPackages_xanmod.ixgbevf
- linuxPackages_xanmod.mxu11x0
- linuxPackages_xanmod.ndiswrapper
- linuxPackages_xanmod.openafs_1_9
- linuxPackages_xanmod.phc-intel
- linuxPackages_xanmod.r8125
- linuxPackages_xanmod.rtl8188eus-aircrack
- linuxPackages_xanmod.rtl8723bs
- linuxPackages_xanmod.rtl8812au
- linuxPackages_xanmod.rtlwifi_new
- linuxPackages_xanmod.rtw88
- linuxPackages_xanmod.sch_cake
- linuxPackages_xanmod.tbs
- linuxPackages_xanmod.xmm7360-pci
- linuxPackages_xanmod.zfs
- linuxPackages_xanmod.zfsStable
- linuxPackages_xanmod.zfsUnstable

  6 packages failed to build:

- linuxPackages_xanmod.amdgpu-pro (linuxKernel.packages.linux_xanmod.amdgpu-pro)
- linuxPackages_xanmod.lttng-modules (linuxKernel.packages.linux_xanmod.lttng-modules)
- linuxPackages_xanmod.nvidia_x11_legacy340 (linuxKernel.packages.linux_xanmod.nvidia_x11_legacy340)
- linuxPackages_xanmod.nvidia_x11_legacy390 (linuxKernel.packages.linux_xanmod.nvidia_x11_legacy390)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta)
- linuxPackages_xanmod.rtl8821ce (linuxKernel.packages.linux_xanmod.rtl8821ce)

  68 packages built:

- linuxPackages_xanmod.kernel (linuxKernel.kernels.linux_xanmod)
- linuxPackages_xanmod.acpi_call (linuxKernel.packages.linux_xanmod.acpi_call)
- linuxPackages_xanmod.akvcam (linuxKernel.packages.linux_xanmod.akvcam)
- linuxPackages_xanmod.apfs (linuxKernel.packages.linux_xanmod.apfs)
- linuxPackages_xanmod.asus-wmi-sensors (linuxKernel.packages.linux_xanmod.asus-wmi-sensors)
- linuxPackages_xanmod.batman_adv (linuxKernel.packages.linux_xanmod.batman_adv)
- linuxPackages_xanmod.bbswitch (linuxKernel.packages.linux_xanmod.bbswitch)
- linuxPackages_xanmod.bcc (linuxKernel.packages.linux_xanmod.bcc)
- linuxPackages_xanmod.bpftrace (linuxKernel.packages.linux_xanmod.bpftrace)
- linuxPackages_xanmod.broadcom_sta (linuxKernel.packages.linux_xanmod.broadcom_sta)
- linuxPackages_xanmod.can-isotp (linuxKernel.packages.linux_xanmod.can-isotp)
- linuxPackages_xanmod.chipsec (linuxKernel.packages.linux_xanmod.chipsec)
- linuxPackages_xanmod.cpupower (linuxKernel.packages.linux_xanmod.cpupower)
- linuxPackages_xanmod.cryptodev (linuxKernel.packages.linux_xanmod.cryptodev)
- linuxPackages_xanmod.digimend (linuxKernel.packages.linux_xanmod.digimend)
- linuxPackages_xanmod.dpdk-kmods (linuxKernel.packages.linux_xanmod.dpdk-kmods)
- linuxPackages_xanmod.facetimehd (linuxKernel.packages.linux_xanmod.facetimehd)
- linuxPackages_xanmod.fwts-efi-runtime (linuxKernel.packages.linux_xanmod.fwts-efi-runtime)
- linuxPackages_xanmod.gcadapter-oc-kmod (linuxKernel.packages.linux_xanmod.gcadapter-oc-kmod)
- linuxPackages_xanmod.hid-nintendo (linuxKernel.packages.linux_xanmod.hid-nintendo)
- linuxPackages_xanmod.hyperv-daemons (linuxKernel.packages.linux_xanmod.hyperv-daemons)
- linuxPackages_xanmod.intel-speed-select (linuxKernel.packages.linux_xanmod.intel-speed-select)
- linuxPackages_xanmod.isgx (linuxKernel.packages.linux_xanmod.isgx)
- linuxPackages_xanmod.it87 (linuxKernel.packages.linux_xanmod.it87)
- linuxPackages_xanmod.jool (linuxKernel.packages.linux_xanmod.jool)
- linuxPackages_xanmod.kvmfr (linuxKernel.packages.linux_xanmod.kvmfr)
- linuxPackages_xanmod.mba6x_bl (linuxKernel.packages.linux_xanmod.mba6x_bl)
- linuxPackages_xanmod.mbp2018-bridge-drv (linuxKernel.packages.linux_xanmod.mbp2018-bridge-drv)
- linuxPackages_xanmod.mwprocapture (linuxKernel.packages.linux_xanmod.mwprocapture)
- linuxPackages_xanmod.netatop (linuxKernel.packages.linux_xanmod.netatop)
- linuxPackages_xanmod.nvidia_x11 (linuxKernel.packages.linux_xanmod.nvidia_x11)
- linuxPackages_xanmod.nvidia_x11_beta (linuxKernel.packages.linux_xanmod.nvidia_x11_beta)
- linuxPackages_xanmod.nvidia_x11_legacy470 (linuxKernel.packages.linux_xanmod.nvidia_x11_legacy470)
- linuxPackages_xanmod.nvidiabl (linuxKernel.packages.linux_xanmod.nvidiabl)
- linuxPackages_xanmod.oci-seccomp-bpf-hook (linuxKernel.packages.linux_xanmod.oci-seccomp-bpf-hook)
- linuxPackages_xanmod.openafs (linuxKernel.packages.linux_xanmod.openafs ,linuxPackages_xanmod.openafs_1_8)
- linuxPackages_xanmod.openrazer (linuxKernel.packages.linux_xanmod.openrazer)
- linuxPackages_xanmod.perf (linuxKernel.packages.linux_xanmod.perf)
- linuxPackages_xanmod.ply (linuxKernel.packages.linux_xanmod.ply)
- linuxPackages_xanmod.r8168 (linuxKernel.packages.linux_xanmod.r8168)
- linuxPackages_xanmod.rr-zen_workaround (linuxKernel.packages.linux_xanmod.rr-zen_workaround)
- linuxPackages_xanmod.rtl8192eu (linuxKernel.packages.linux_xanmod.rtl8192eu)
- linuxPackages_xanmod.rtl8814au (linuxKernel.packages.linux_xanmod.rtl8814au)
- linuxPackages_xanmod.rtl8821au (linuxKernel.packages.linux_xanmod.rtl8821au)
- linuxPackages_xanmod.rtl8821cu (linuxKernel.packages.linux_xanmod.rtl8821cu)
- linuxPackages_xanmod.rtl88x2bu (linuxKernel.packages.linux_xanmod.rtl88x2bu)
- linuxPackages_xanmod.rtl88xxau-aircrack (linuxKernel.packages.linux_xanmod.rtl88xxau-aircrack)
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
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- linuxPackages_xanmod.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod.virtualboxGuestAdditions)
- linuxPackages_xanmod.x86_energy_perf_policy (linuxKernel.packages.linux_xanmod.x86_energy_perf_policy)
- linuxPackages_xanmod.xpadneo (linuxKernel.packages.linux_xanmod.xpadneo)
- linuxPackages_xanmod.zenpower (linuxKernel.packages.linux_xanmod.zenpower)
