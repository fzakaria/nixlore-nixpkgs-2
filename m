From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-21.05] linux_{4_14,4_19,5_4,5_10,5_13}_hardened: update patches
Date: Tue, 07 Sep 2021 21:25:19 +0000
Message-ID: <137029.r748439830@nixpkgs.nixlore.dev>
In-Reply-To: <137029@nixpkgs.nixlore.dev>
References: <137029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137029#pullrequestreview-748439830
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 137029` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  24 packages marked as broken and skipped:

- linuxPackages_hardened.anbox
- linuxPackages_hardened.ixgbevf
- linuxPackages_hardened.lttng-modules
- linuxPackages_hardened.ndiswrapper
- linuxPackages_hardened.openafs
- linuxPackages_hardened.openafs_1_9
- linuxPackages_hardened.phc-intel
- linuxPackages_hardened.r8125
- linuxPackages_hardened.rtl8723bs
- linuxPackages_hardened.rtl8812au
- linuxPackages_hardened.sch_cake
- linuxPackages_hardened.tbs
- linuxPackages_latest_hardened.anbox
- linuxPackages_latest_hardened.ixgbevf
- linuxPackages_latest_hardened.lttng-modules
- linuxPackages_latest_hardened.ndiswrapper
- linuxPackages_latest_hardened.openafs
- linuxPackages_latest_hardened.openafs_1_9
- linuxPackages_latest_hardened.phc-intel
- linuxPackages_latest_hardened.r8125
- linuxPackages_latest_hardened.rtl8723bs
- linuxPackages_latest_hardened.rtl8812au
- linuxPackages_latest_hardened.sch_cake
- linuxPackages_latest_hardened.tbs

  3 packages failed to build:

- linuxPackages_hardened.amdgpu-pro (linuxPackages_latest_hardened.amdgpu-pro)
- linuxPackages_hardened.mxu11x0 (linuxPackages_latest_hardened.mxu11x0)
- linuxPackages_hardened.nvidia_x11_legacy340 (linuxPackages_latest_hardened.nvidia_x11_legacy340)

  62 packages built:

- linuxPackages_hardened.acpi_call (linuxPackages_latest_hardened.acpi_call)
- linuxPackages_hardened.akvcam (linuxPackages_latest_hardened.akvcam)
- linuxPackages_hardened.asus-wmi-sensors (linuxPackages_latest_hardened.asus-wmi-sensors)
- linuxPackages_hardened.batman_adv (linuxPackages_latest_hardened.batman_adv)
- linuxPackages_hardened.bbswitch (linuxPackages_latest_hardened.bbswitch)
- linuxPackages_hardened.bcc (linuxPackages_latest_hardened.bcc)
- linuxPackages_hardened.bpftrace (linuxPackages_latest_hardened.bpftrace)
- linuxPackages_hardened.broadcom_sta (linuxPackages_latest_hardened.broadcom_sta)
- linuxPackages_hardened.can-isotp (linuxPackages_latest_hardened.can-isotp)
- linuxPackages_hardened.chipsec (linuxPackages_latest_hardened.chipsec)
- linuxPackages_hardened.cryptodev (linuxPackages_latest_hardened.cryptodev)
- linuxPackages_hardened.ddcci-driver (linuxPackages_latest_hardened.ddcci-driver)
- linuxPackages_hardened.digimend (linuxPackages_latest_hardened.digimend)
- linuxPackages_hardened.dpdk-kmods (linuxPackages_latest_hardened.dpdk-kmods)
- linuxPackages_hardened.ena (linuxPackages_latest_hardened.ena)
- linuxPackages_hardened.evdi (linuxPackages_latest_hardened.evdi)
- linuxPackages_hardened.facetimehd (linuxPackages_latest_hardened.facetimehd)
- linuxPackages_hardened.fwts-efi-runtime (linuxPackages_latest_hardened.fwts-efi-runtime)
- linuxPackages_hardened.gcadapter-oc-kmod (linuxPackages_latest_hardened.gcadapter-oc-kmod)
- linuxPackages_hardened.hid-nintendo (linuxPackages_latest_hardened.hid-nintendo)
- linuxPackages_hardened.isgx (linuxPackages_latest_hardened.isgx)
- linuxPackages_hardened.it87 (linuxPackages_latest_hardened.it87)
- linuxPackages_hardened.jool (linuxPackages_latest_hardened.jool)
- linuxPackages_hardened.kernel (linuxPackages_latest_hardened.kernel)
- linuxPackages_hardened.mba6x_bl (linuxPackages_latest_hardened.mba6x_bl)
- linuxPackages_hardened.mbp2018-bridge-drv (linuxPackages_latest_hardened.mbp2018-bridge-drv)
- linuxPackages_hardened.mwprocapture (linuxPackages_latest_hardened.mwprocapture)
- linuxPackages_hardened.netatop (linuxPackages_latest_hardened.netatop)
- linuxPackages_hardened.nvidia_x11 (linuxPackages_latest_hardened.nvidia_x11)
- linuxPackages_hardened.nvidia_x11_beta (linuxPackages_latest_hardened.nvidia_x11_beta)
- linuxPackages_hardened.nvidia_x11_legacy390 (linuxPackages_latest_hardened.nvidia_x11_legacy390)
- linuxPackages_hardened.nvidia_x11_vulkan_beta (linuxPackages_latest_hardened.nvidia_x11_vulkan_beta)
- linuxPackages_hardened.nvidiabl (linuxPackages_latest_hardened.nvidiabl)
- linuxPackages_hardened.oci-seccomp-bpf-hook (linuxPackages_latest_hardened.oci-seccomp-bpf-hook)
- linuxPackages_hardened.openrazer (linuxPackages_latest_hardened.openrazer)
- linuxPackages_hardened.r8168 (linuxPackages_latest_hardened.r8168)
- linuxPackages_hardened.rtl8192eu (linuxPackages_latest_hardened.rtl8192eu)
- linuxPackages_hardened.rtl8814au (linuxPackages_latest_hardened.rtl8814au)
- linuxPackages_hardened.rtl8821au (linuxPackages_latest_hardened.rtl8821au)
- linuxPackages_hardened.rtl8821ce (linuxPackages_latest_hardened.rtl8821ce)
- linuxPackages_hardened.rtl8821cu (linuxPackages_latest_hardened.rtl8821cu)
- linuxPackages_hardened.rtl88x2bu (linuxPackages_latest_hardened.rtl88x2bu)
- linuxPackages_hardened.rtl88xxau-aircrack (linuxPackages_latest_hardened.rtl88xxau-aircrack)
- linuxPackages_hardened.rtlwifi_new (linuxPackages_latest_hardened.rtlwifi_new)
- linuxPackages_hardened.rtw89 (linuxPackages_latest_hardened.rtw89)
- linuxPackages_hardened.sysdig (linuxPackages_latest_hardened.sysdig)
- linuxPackages_hardened.system76 (linuxPackages_latest_hardened.system76)
- linuxPackages_hardened.system76-acpi (linuxPackages_latest_hardened.system76-acpi)
- linuxPackages_hardened.system76-io (linuxPackages_latest_hardened.system76-io)
- linuxPackages_hardened.systemtap (linuxPackages_latest_hardened.systemtap)
- linuxPackages_hardened.tp_smapi (linuxPackages_latest_hardened.tp_smapi)
- linuxPackages_hardened.tuxedo-keyboard (linuxPackages_latest_hardened.tuxedo-keyboard)
- linuxPackages_hardened.v4l2loopback (linuxPackages_latest_hardened.v4l2loopback)
- linuxPackages_hardened.v86d (linuxPackages_latest_hardened.v86d)
- linuxPackages_hardened.vendor-reset (linuxPackages_latest_hardened.vendor-reset)
- linuxPackages_hardened.vhba (linuxPackages_latest_hardened.vhba)
- linuxPackages_hardened.virtualbox (linuxPackages_latest_hardened.virtualbox)
- linuxPackages_hardened.virtualboxGuestAdditions (linuxPackages_latest_hardened.virtualboxGuestAdditions)
- linuxPackages_hardened.xpadneo (linuxPackages_latest_hardened.xpadneo)
- linuxPackages_hardened.zenpower (linuxPackages_latest_hardened.zenpower)
- linuxPackages_hardened.zfs (linuxPackages_latest_hardened.zfs)
- linuxPackages_hardened.zfsUnstable (linuxPackages_latest_hardened.zfsUnstable)

Reviewed-by: ajs124 <ajs124@users.noreply.github.com>
