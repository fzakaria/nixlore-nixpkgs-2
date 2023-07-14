From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/hardened/patches/6.4: init at 6.4.3-hardened1
Date: Fri, 14 Jul 2023 16:04:30 +0000
Message-ID: <242946.c1636067979@nixpkgs.nixlore.dev>
In-Reply-To: <242946@nixpkgs.nixlore.dev>
References: <242946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242946#issuecomment-1636067979
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 242946` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  52 packages marked as broken and skipped:

- linuxKernel.packages.linux_6_4_hardened.akvcam
- linuxKernel.packages.linux_6_4_hardened.can-isotp
- linuxKernel.packages.linux_6_4_hardened.dddvb
- linuxKernel.packages.linux_6_4_hardened.dpdk
- linuxKernel.packages.linux_6_4_hardened.dpdk.doc
- linuxKernel.packages.linux_6_4_hardened.dpdk.kmod
- linuxKernel.packages.linux_6_4_hardened.intel-speed-select
- linuxKernel.packages.linux_6_4_hardened.ixgbevf
- linuxKernel.packages.linux_6_4_hardened.lkrg
- linuxKernel.packages.linux_6_4_hardened.mxu11x0
- linuxKernel.packages.linux_6_4_hardened.ndiswrapper
- linuxKernel.packages.linux_6_4_hardened.nvidia_x11_legacy340
- linuxKernel.packages.linux_6_4_hardened.nvidia_x11_legacy340.bin
- linuxKernel.packages.linux_6_4_hardened.nvidia_x11_legacy390
- linuxKernel.packages.linux_6_4_hardened.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_6_4_hardened.nvidiabl
- linuxKernel.packages.linux_6_4_hardened.openafs
- linuxKernel.packages.linux_6_4_hardened.openafs_1_8
- linuxKernel.packages.linux_6_4_hardened.phc-intel
- linuxKernel.packages.linux_6_4_hardened.r8125
- linuxKernel.packages.linux_6_4_hardened.r8168
- linuxKernel.packages.linux_6_4_hardened.rtl8188eus-aircrack
- linuxKernel.packages.linux_6_4_hardened.tbs
- linuxKernel.packages.linux_6_4_hardened.zfs
- linuxKernel.packages.linux_6_4_hardened.zfsStable
- linuxKernel.packages.linux_6_4_hardened.zfsUnstable
- linuxPackages_6_4_hardened.akvcam
- linuxPackages_6_4_hardened.can-isotp
- linuxPackages_6_4_hardened.dddvb
- linuxPackages_6_4_hardened.dpdk
- linuxPackages_6_4_hardened.dpdk.doc
- linuxPackages_6_4_hardened.dpdk.kmod
- linuxPackages_6_4_hardened.intel-speed-select
- linuxPackages_6_4_hardened.ixgbevf
- linuxPackages_6_4_hardened.lkrg
- linuxPackages_6_4_hardened.mxu11x0
- linuxPackages_6_4_hardened.ndiswrapper
- linuxPackages_6_4_hardened.nvidia_x11_legacy340
- linuxPackages_6_4_hardened.nvidia_x11_legacy340.bin
- linuxPackages_6_4_hardened.nvidia_x11_legacy390
- linuxPackages_6_4_hardened.nvidia_x11_legacy390.bin
- linuxPackages_6_4_hardened.nvidiabl
- linuxPackages_6_4_hardened.openafs
- linuxPackages_6_4_hardened.openafs_1_8
- linuxPackages_6_4_hardened.phc-intel
- linuxPackages_6_4_hardened.r8125
- linuxPackages_6_4_hardened.r8168
- linuxPackages_6_4_hardened.rtl8188eus-aircrack
- linuxPackages_6_4_hardened.tbs
- linuxPackages_6_4_hardened.zfs
- linuxPackages_6_4_hardened.zfsStable
- linuxPackages_6_4_hardened.zfsUnstable

  10 packages failed to build:

- linuxPackages_6_4_hardened.ddcci-driver (linuxKernel.packages.linux_6_4_hardened.ddcci-driver)
- linuxPackages_6_4_hardened.hyperv-daemons (linuxKernel.packages.linux_6_4_hardened.hyperv-daemons)
- linuxPackages_6_4_hardened.isgx (linuxKernel.packages.linux_6_4_hardened.isgx)
- linuxPackages_6_4_hardened.lttng-modules (linuxKernel.packages.linux_6_4_hardened.lttng-modules)
- linuxPackages_6_4_hardened.mba6x_bl (linuxKernel.packages.linux_6_4_hardened.mba6x_bl)
- linuxPackages_6_4_hardened.mbp2018-bridge-drv (linuxKernel.packages.linux_6_4_hardened.mbp2018-bridge-drv)
- linuxPackages_6_4_hardened.mwprocapture (linuxKernel.packages.linux_6_4_hardened.mwprocapture)
- linuxPackages_6_4_hardened.system76-acpi (linuxKernel.packages.linux_6_4_hardened.system76-acpi)
- linuxPackages_6_4_hardened.tp_smapi (linuxKernel.packages.linux_6_4_hardened.tp_smapi)
- linuxPackages_6_4_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_6_4_hardened.virtualboxGuestAdditions)

  105 packages built:

- linux_6_4_hardened (linuxPackages_6_4_hardened.kernel)
- linux_6_4_hardened.dev (linuxPackages_6_4_hardened.kernel.dev)
- linuxPackages_6_4_hardened.acpi_call (linuxKernel.packages.linux_6_4_hardened.acpi_call)
- linuxPackages_6_4_hardened.amdgpu-pro (linuxKernel.packages.linux_6_4_hardened.amdgpu-pro)
- linuxPackages_6_4_hardened.amdgpu-pro.vulkan (linuxKernel.packages.linux_6_4_hardened.amdgpu-pro.vulkan)
- linuxPackages_6_4_hardened.apfs (linuxKernel.packages.linux_6_4_hardened.apfs)
- linuxPackages_6_4_hardened.asus-ec-sensors (linuxKernel.packages.linux_6_4_hardened.asus-ec-sensors)
- linuxPackages_6_4_hardened.asus-wmi-sensors (linuxKernel.packages.linux_6_4_hardened.asus-wmi-sensors)
- linuxPackages_6_4_hardened.ax99100 (linuxKernel.packages.linux_6_4_hardened.ax99100)
- linuxPackages_6_4_hardened.batman_adv (linuxKernel.packages.linux_6_4_hardened.batman_adv)
- linuxPackages_6_4_hardened.bbswitch (linuxKernel.packages.linux_6_4_hardened.bbswitch)
- linuxPackages_6_4_hardened.bcc (linuxKernel.packages.linux_6_4_hardened.bcc)
- linuxPackages_6_4_hardened.bcc.man (linuxKernel.packages.linux_6_4_hardened.bcc.man)
- linuxPackages_6_4_hardened.bpftrace (linuxKernel.packages.linux_6_4_hardened.bpftrace)
- linuxPackages_6_4_hardened.bpftrace.man (linuxKernel.packages.linux_6_4_hardened.bpftrace.man)
- linuxPackages_6_4_hardened.broadcom_sta (linuxKernel.packages.linux_6_4_hardened.broadcom_sta)
- linuxPackages_6_4_hardened.ch9344 (linuxKernel.packages.linux_6_4_hardened.ch9344)
- linuxPackages_6_4_hardened.chipsec (linuxKernel.packages.linux_6_4_hardened.chipsec)
- linuxPackages_6_4_hardened.chipsec.dist (linuxKernel.packages.linux_6_4_hardened.chipsec.dist)
- linuxPackages_6_4_hardened.cpupower (linuxKernel.packages.linux_6_4_hardened.cpupower)
- linuxPackages_6_4_hardened.cryptodev (linuxKernel.packages.linux_6_4_hardened.cryptodev)
- linuxPackages_6_4_hardened.digimend (linuxKernel.packages.linux_6_4_hardened.digimend)
- linuxPackages_6_4_hardened.dpdk-kmods (linuxKernel.packages.linux_6_4_hardened.dpdk-kmods)
- linuxPackages_6_4_hardened.ena (linuxKernel.packages.linux_6_4_hardened.ena)
- linuxPackages_6_4_hardened.evdi (linuxKernel.packages.linux_6_4_hardened.evdi)
- linuxPackages_6_4_hardened.facetimehd (linuxKernel.packages.linux_6_4_hardened.facetimehd)
- linuxPackages_6_4_hardened.fwts-efi-runtime (linuxKernel.packages.linux_6_4_hardened.fwts-efi-runtime)
- linuxPackages_6_4_hardened.gcadapter-oc-kmod (linuxKernel.packages.linux_6_4_hardened.gcadapter-oc-kmod)
- linuxPackages_6_4_hardened.hid-ite8291r3 (linuxKernel.packages.linux_6_4_hardened.hid-ite8291r3)
- linuxPackages_6_4_hardened.hid-nintendo (linuxKernel.packages.linux_6_4_hardened.hid-nintendo)
- linuxPackages_6_4_hardened.hyperv-daemons.bin (linuxKernel.packages.linux_6_4_hardened.hyperv-daemons.bin)
- linuxPackages_6_4_hardened.hyperv-daemons.lib (linuxKernel.packages.linux_6_4_hardened.hyperv-daemons.lib)
- linuxPackages_6_4_hardened.ipu6-drivers (linuxKernel.packages.linux_6_4_hardened.ipu6-drivers)
- linuxPackages_6_4_hardened.it87 (linuxKernel.packages.linux_6_4_hardened.it87)
- linuxPackages_6_4_hardened.ithc (linuxKernel.packages.linux_6_4_hardened.ithc)
- linuxPackages_6_4_hardened.ivsc-driver (linuxKernel.packages.linux_6_4_hardened.ivsc-driver)
- linuxPackages_6_4_hardened.jool (linuxKernel.packages.linux_6_4_hardened.jool)
- linuxPackages_6_4_hardened.kvdo (linuxKernel.packages.linux_6_4_hardened.kvdo)
- linuxPackages_6_4_hardened.kvmfr (linuxKernel.packages.linux_6_4_hardened.kvmfr)
- linuxPackages_6_4_hardened.lenovo-legion-module (linuxKernel.packages.linux_6_4_hardened.lenovo-legion-module)
- linuxPackages_6_4_hardened.liquidtux (linuxKernel.packages.linux_6_4_hardened.liquidtux)
- linuxPackages_6_4_hardened.netatop (linuxKernel.packages.linux_6_4_hardened.netatop)
- linuxPackages_6_4_hardened.new-lg4ff (linuxKernel.packages.linux_6_4_hardened.new-lg4ff)
- linuxPackages_6_4_hardened.nvidia_x11 (linuxKernel.packages.linux_6_4_hardened.nvidia_x11 ,linuxPackages_6_4_hardened.nvidia_x11_beta ,linuxPackages_6_4_hardened.nvidia_x11_production)
- linuxPackages_6_4_hardened.nvidia_x11.bin (linuxKernel.packages.linux_6_4_hardened.nvidia_x11.bin ,linuxPackages_6_4_hardened.nvidia_x11_beta.bin ,linuxPackages_6_4_hardened.nvidia_x11_production.bin)
- linuxPackages_6_4_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_6_4_hardened.nvidia_x11.firmware ,linuxPackages_6_4_hardened.nvidia_x11_beta.firmware ,linuxPackages_6_4_hardened.nvidia_x11_production.firmware)
- linuxPackages_6_4_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_6_4_hardened.nvidia_x11.lib32 ,linuxPackages_6_4_hardened.nvidia_x11_beta.lib32 ,linuxPackages_6_4_hardened.nvidia_x11_production.lib32)
- linuxPackages_6_4_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_6_4_hardened.nvidia_x11_beta_open ,linuxPackages_6_4_hardened.nvidia_x11_production_open ,linuxPackages_6_4_hardened.nvidia_x11_stable_open)
- linuxPackages_6_4_hardened.nvidia_x11_legacy470 (linuxKernel.packages.linux_6_4_hardened.nvidia_x11_legacy470)
- linuxPackages_6_4_hardened.nvidia_x11_legacy470.bin (linuxKernel.packages.linux_6_4_hardened.nvidia_x11_legacy470.bin)
- linuxPackages_6_4_hardened.nvidia_x11_legacy470.lib32 (linuxKernel.packages.linux_6_4_hardened.nvidia_x11_legacy470.lib32)
- linuxPackages_6_4_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_6_4_hardened.nvidia_x11_vulkan_beta)
- linuxPackages_6_4_hardened.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_6_4_hardened.nvidia_x11_vulkan_beta.bin)
- linuxPackages_6_4_hardened.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_6_4_hardened.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_6_4_hardened.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_6_4_hardened.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_6_4_hardened.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_6_4_hardened.nvidia_x11_vulkan_beta_open)
- linuxPackages_6_4_hardened.oci-seccomp-bpf-hook (linuxKernel.packages.linux_6_4_hardened.oci-seccomp-bpf-hook)
- linuxPackages_6_4_hardened.oci-seccomp-bpf-hook.man (linuxKernel.packages.linux_6_4_hardened.oci-seccomp-bpf-hook.man)
- linuxPackages_6_4_hardened.odp-dpdk (linuxKernel.packages.linux_6_4_hardened.odp-dpdk)
- linuxPackages_6_4_hardened.openrazer (linuxKernel.packages.linux_6_4_hardened.openrazer)
- linuxPackages_6_4_hardened.perf (linuxKernel.packages.linux_6_4_hardened.perf)
- linuxPackages_6_4_hardened.perf.debug (linuxKernel.packages.linux_6_4_hardened.perf.debug)
- linuxPackages_6_4_hardened.pktgen (linuxKernel.packages.linux_6_4_hardened.pktgen)
- linuxPackages_6_4_hardened.ply (linuxKernel.packages.linux_6_4_hardened.ply)
- linuxPackages_6_4_hardened.prl-tools (linuxKernel.packages.linux_6_4_hardened.prl-tools)
- linuxPackages_6_4_hardened.qc71_laptop (linuxKernel.packages.linux_6_4_hardened.qc71_laptop)
- linuxPackages_6_4_hardened.rr-zen_workaround (linuxKernel.packages.linux_6_4_hardened.rr-zen_workaround)
- linuxPackages_6_4_hardened.rtl8189es (linuxKernel.packages.linux_6_4_hardened.rtl8189es)
- linuxPackages_6_4_hardened.rtl8189fs (linuxKernel.packages.linux_6_4_hardened.rtl8189fs)
- linuxPackages_6_4_hardened.rtl8192eu (linuxKernel.packages.linux_6_4_hardened.rtl8192eu)
- linuxPackages_6_4_hardened.rtl8723ds (linuxKernel.packages.linux_6_4_hardened.rtl8723ds)
- linuxPackages_6_4_hardened.rtl8812au (linuxKernel.packages.linux_6_4_hardened.rtl8812au)
- linuxPackages_6_4_hardened.rtl8814au (linuxKernel.packages.linux_6_4_hardened.rtl8814au)
- linuxPackages_6_4_hardened.rtl8821au (linuxKernel.packages.linux_6_4_hardened.rtl8821au)
- linuxPackages_6_4_hardened.rtl8821ce (linuxKernel.packages.linux_6_4_hardened.rtl8821ce)
- linuxPackages_6_4_hardened.rtl8821cu (linuxKernel.packages.linux_6_4_hardened.rtl8821cu)
- linuxPackages_6_4_hardened.rtl88x2bu (linuxKernel.packages.linux_6_4_hardened.rtl88x2bu)
- linuxPackages_6_4_hardened.rtl88xxau-aircrack (linuxKernel.packages.linux_6_4_hardened.rtl88xxau-aircrack)
- linuxPackages_6_4_hardened.rtw88 (linuxPackages_6_4_hardened.rtlwifi_new)
- linuxPackages_6_4_hardened.stdenv (linuxKernel.packages.linux_6_4_hardened.stdenv)
- linuxPackages_6_4_hardened.sysdig (linuxKernel.packages.linux_6_4_hardened.sysdig)
- linuxPackages_6_4_hardened.system76 (linuxKernel.packages.linux_6_4_hardened.system76)
- linuxPackages_6_4_hardened.system76-io (linuxKernel.packages.linux_6_4_hardened.system76-io)
- linuxPackages_6_4_hardened.system76-power (linuxKernel.packages.linux_6_4_hardened.system76-power)
- linuxPackages_6_4_hardened.system76-scheduler (linuxKernel.packages.linux_6_4_hardened.system76-scheduler)
- linuxPackages_6_4_hardened.systemtap (linuxKernel.packages.linux_6_4_hardened.systemtap)
- linuxPackages_6_4_hardened.tmon (linuxKernel.packages.linux_6_4_hardened.tmon)
- linuxPackages_6_4_hardened.turbostat (linuxKernel.packages.linux_6_4_hardened.turbostat)
- linuxPackages_6_4_hardened.tuxedo-keyboard (linuxKernel.packages.linux_6_4_hardened.tuxedo-keyboard)
- linuxPackages_6_4_hardened.usbip (linuxKernel.packages.linux_6_4_hardened.usbip)
- linuxPackages_6_4_hardened.v4l2loopback (linuxKernel.packages.linux_6_4_hardened.v4l2loopback)
- linuxPackages_6_4_hardened.v4l2loopback.bin (linuxKernel.packages.linux_6_4_hardened.v4l2loopback.bin)
- linuxPackages_6_4_hardened.v86d (linuxKernel.packages.linux_6_4_hardened.v86d)
- linuxPackages_6_4_hardened.veikk-linux-driver (linuxKernel.packages.linux_6_4_hardened.veikk-linux-driver)
- linuxPackages_6_4_hardened.vendor-reset (linuxKernel.packages.linux_6_4_hardened.vendor-reset)
- linuxPackages_6_4_hardened.vhba (linuxKernel.packages.linux_6_4_hardened.vhba)
- linuxPackages_6_4_hardened.virtio_vmmci (linuxKernel.packages.linux_6_4_hardened.virtio_vmmci)
- linuxPackages_6_4_hardened.virtualbox (linuxKernel.packages.linux_6_4_hardened.virtualbox)
- linuxPackages_6_4_hardened.vm-tools (linuxKernel.packages.linux_6_4_hardened.vm-tools)
- linuxPackages_6_4_hardened.vmm_clock (linuxKernel.packages.linux_6_4_hardened.vmm_clock)
- linuxPackages_6_4_hardened.vmware (linuxKernel.packages.linux_6_4_hardened.vmware)
- linuxPackages_6_4_hardened.x86_energy_perf_policy (linuxKernel.packages.linux_6_4_hardened.x86_energy_perf_policy)
- linuxPackages_6_4_hardened.xone (linuxKernel.packages.linux_6_4_hardened.xone)
- linuxPackages_6_4_hardened.xpadneo (linuxKernel.packages.linux_6_4_hardened.xpadneo)
- linuxPackages_6_4_hardened.zenpower (linuxKernel.packages.linux_6_4_hardened.zenpower)
