From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-kernels: 5.12.19
Date: Thu, 22 Jul 2021 21:16:26 +0000
Message-ID: <131113.r713242739@nixpkgs.nixlore.dev>
In-Reply-To: <131113@nixpkgs.nixlore.dev>
References: <131113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131113#pullrequestreview-713242739
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/131113

18 packages marked as broken and skipped:
linuxPackages_lqx.anbox linuxPackages_lqx.ixgbevf linuxPackages_lqx.mxu11x0 linuxPackages_lqx.ndiswrapper linuxPackages_lqx.phc-intel linuxPackages_lqx.r8125 linuxPackages_lqx.rtl8723bs linuxPackages_lqx.sch_cake linuxPackages_lqx.tbs linuxPackages_zen.anbox linuxPackages_zen.ixgbevf linuxPackages_zen.mxu11x0 linuxPackages_zen.ndiswrapper linuxPackages_zen.phc-intel linuxPackages_zen.r8125 linuxPackages_zen.rtl8723bs linuxPackages_zen.sch_cake linuxPackages_zen.tbs

6 packages failed to build:
linuxPackages_lqx.amdgpu-pro linuxPackages_lqx.nvidia_x11_legacy340 linuxPackages_lqx.nvidia_x11_vulkan_beta linuxPackages_zen.amdgpu-pro linuxPackages_zen.nvidia_x11_legacy340 linuxPackages_zen.nvidia_x11_vulkan_beta

156 packages built:
linuxPackages_lqx.acpi_call linuxPackages_lqx.akvcam linuxPackages_lqx.apfs linuxPackages_lqx.asus-wmi-sensors linuxPackages_lqx.batman_adv linuxPackages_lqx.bbswitch linuxPackages_lqx.bcc linuxPackages_lqx.bpftrace linuxPackages_lqx.broadcom_sta linuxPackages_lqx.can-isotp linuxPackages_lqx.chipsec linuxPackages_lqx.cpupower linuxPackages_lqx.cryptodev linuxPackages_lqx.ddcci-driver linuxPackages_lqx.digimend linuxPackages_lqx.dpdk-kmods linuxPackages_lqx.ena linuxPackages_lqx.evdi linuxPackages_lqx.facetimehd linuxPackages_lqx.fwts-efi-runtime linuxPackages_lqx.gcadapter-oc-kmod linuxPackages_lqx.hid-nintendo linuxPackages_lqx.hyperv-daemons linuxPackages_lqx.intel-speed-select linuxPackages_lqx.isgx linuxPackages_lqx.it87 linuxPackages_lqx.jool linux_lqx linuxPackages_lqx.kvmfr linuxPackages_lqx.lttng-modules linuxPackages_lqx.mba6x_bl linuxPackages_lqx.mbp2018-bridge-drv linuxPackages_lqx.mwprocapture linuxPackages_lqx.netatop linuxPackages_lqx.nvidia_x11 linuxPackages_lqx.nvidia_x11_beta linuxPackages_lqx.nvidia_x11_legacy390 linuxPackages_lqx.nvidiabl linuxPackages_lqx.oci-seccomp-bpf-hook linuxPackages_lqx.openafs linuxPackages_lqx.openafs_1_9 linuxPackages_lqx.openrazer linuxPackages_lqx.perf linuxPackages_lqx.ply linuxPackages_lqx.r8168 linuxPackages_lqx.rtl8188eus-aircrack linuxPackages_lqx.rtl8192eu linuxPackages_lqx.rtl8812au linuxPackages_lqx.rtl8814au linuxPackages_lqx.rtl8821au linuxPackages_lqx.rtl8821ce linuxPackages_lqx.rtl8821cu linuxPackages_lqx.rtl88x2bu linuxPackages_lqx.rtl88xxau-aircrack linuxPackages_lqx.rtw88 linuxPackages_lqx.rtw89 linuxPackages_lqx.sysdig linuxPackages_lqx.system76 linuxPackages_lqx.system76-acpi linuxPackages_lqx.system76-io linuxPackages_lqx.systemtap linuxPackages_lqx.tmon linuxPackages_lqx.tp_smapi linuxPackages_lqx.turbostat linuxPackages_lqx.tuxedo-keyboard linuxPackages_lqx.usbip linuxPackages_lqx.v4l2loopback linuxPackages_lqx.v86d linuxPackages_lqx.veikk-linux-driver linuxPackages_lqx.vendor-reset linuxPackages_lqx.vhba linuxPackages_lqx.virtualbox linuxPackages_lqx.virtualboxGuestAdditions linuxPackages_lqx.x86_energy_perf_policy linuxPackages_lqx.xmm7360-pci linuxPackages_lqx.xpadneo linuxPackages_lqx.zenpower linuxPackages_lqx.zfs linuxPackages_zen.acpi_call linuxPackages_zen.akvcam linuxPackages_zen.apfs linuxPackages_zen.asus-wmi-sensors linuxPackages_zen.batman_adv linuxPackages_zen.bbswitch linuxPackages_zen.bcc linuxPackages_zen.bpftrace linuxPackages_zen.broadcom_sta linuxPackages_zen.can-isotp linuxPackages_zen.chipsec linuxPackages_zen.cpupower linuxPackages_zen.cryptodev linuxPackages_zen.ddcci-driver linuxPackages_zen.digimend linuxPackages_zen.dpdk-kmods linuxPackages_zen.ena linuxPackages_zen.evdi linuxPackages_zen.facetimehd linuxPackages_zen.fwts-efi-runtime linuxPackages_zen.gcadapter-oc-kmod linuxPackages_zen.hid-nintendo linuxPackages_zen.hyperv-daemons linuxPackages_zen.intel-speed-select linuxPackages_zen.isgx linuxPackages_zen.it87 linuxPackages_zen.jool linux_zen linuxPackages_zen.kvmfr linuxPackages_zen.lttng-modules linuxPackages_zen.mba6x_bl linuxPackages_zen.mbp2018-bridge-drv linuxPackages_zen.mwprocapture linuxPackages_zen.netatop linuxPackages_zen.nvidia_x11 linuxPackages_zen.nvidia_x11_beta linuxPackages_zen.nvidia_x11_legacy390 linuxPackages_zen.nvidiabl linuxPackages_zen.oci-seccomp-bpf-hook linuxPackages_zen.openafs linuxPackages_zen.openafs_1_9 linuxPackages_zen.openrazer linuxPackages_zen.perf linuxPackages_zen.ply linuxPackages_zen.r8168 linuxPackages_zen.rtl8188eus-aircrack linuxPackages_zen.rtl8192eu linuxPackages_zen.rtl8812au linuxPackages_zen.rtl8814au linuxPackages_zen.rtl8821au linuxPackages_zen.rtl8821ce linuxPackages_zen.rtl8821cu linuxPackages_zen.rtl88x2bu linuxPackages_zen.rtl88xxau-aircrack linuxPackages_zen.rtw88 linuxPackages_zen.rtw89 linuxPackages_zen.sysdig linuxPackages_zen.system76 linuxPackages_zen.system76-acpi linuxPackages_zen.system76-io linuxPackages_zen.systemtap linuxPackages_zen.tmon linuxPackages_zen.tp_smapi linuxPackages_zen.turbostat linuxPackages_zen.tuxedo-keyboard linuxPackages_zen.usbip linuxPackages_zen.v4l2loopback linuxPackages_zen.v86d linuxPackages_zen.veikk-linux-driver linuxPackages_zen.vendor-reset linuxPackages_zen.vhba linuxPackages_zen.virtualbox linuxPackages_zen.virtualboxGuestAdditions linuxPackages_zen.x86_energy_perf_policy linuxPackages_zen.xmm7360-pci linuxPackages_zen.xpadneo linuxPackages_zen.zenpower linuxPackages_zen.zfs
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
