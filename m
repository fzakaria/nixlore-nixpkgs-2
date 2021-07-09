From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] (linux_testing_)bcachefs(-tools): 5.9.0-2020.11.20 -> 5.13-2021-07-08
Date: Fri, 09 Jul 2021 14:29:44 +0000
Message-ID: <123765.c877230950@nixpkgs.nixlore.dev>
In-Reply-To: <123765@nixpkgs.nixlore.dev>
References: <123765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123765#issuecomment-877230950
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 123765` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

9 packages marked as broken and skipped:

- linuxPackages_testing_bcachefs.anbox
- linuxPackages_testing_bcachefs.ixgbevf
- linuxPackages_testing_bcachefs.mxu11x0
- linuxPackages_testing_bcachefs.ndiswrapper
- linuxPackages_testing_bcachefs.phc-intel
- linuxPackages_testing_bcachefs.r8125
- linuxPackages_testing_bcachefs.rtl8723bs
- linuxPackages_testing_bcachefs.sch_cake
- linuxPackages_testing_bcachefs.tbs

  10 packages failed to build and are new build failures:

- linuxPackages_testing_bcachefs.amdgpu-pro: log was empty
- linuxPackages_testing_bcachefs.evdi: log was empty
- linuxPackages_testing_bcachefs.nvidia_x11: log was empty
- linuxPackages_testing_bcachefs.nvidia_x11_legacy340: log was empty
- linuxPackages_testing_bcachefs.nvidia_x11_legacy390: log was empty
- linuxPackages_testing_bcachefs.nvidia_x11_vulkan_beta: log was empty
- linuxPackages_testing_bcachefs.openafs: log was empty
- (linuxPackages_testing_bcachefs.openafs_1_8): log was empty
- linuxPackages_testing_bcachefs.openafs_1_9: log was empty
- linuxPackages_testing_bcachefs.virtualboxGuestAdditions: log was empty

72 packages built:

- bcachefs-tools
- linuxPackages_testing_bcachefs.acpi_call
- linuxPackages_testing_bcachefs.akvcam
- linuxPackages_testing_bcachefs.apfs
- linuxPackages_testing_bcachefs.asus-wmi-sensors
- linuxPackages_testing_bcachefs.batman_adv
- linuxPackages_testing_bcachefs.bbswitch
- linuxPackages_testing_bcachefs.bcc
- linuxPackages_testing_bcachefs.bpftrace
- linuxPackages_testing_bcachefs.broadcom_sta
- linuxPackages_testing_bcachefs.can-isotp
- linuxPackages_testing_bcachefs.chipsec
- linuxPackages_testing_bcachefs.cpupower
- linuxPackages_testing_bcachefs.cryptodev
- linuxPackages_testing_bcachefs.ddcci-driver
- linuxPackages_testing_bcachefs.digimend
- linuxPackages_testing_bcachefs.dpdk-kmods
- linuxPackages_testing_bcachefs.ena
- linuxPackages_testing_bcachefs.facetimehd
- linuxPackages_testing_bcachefs.fwts-efi-runtime
- linuxPackages_testing_bcachefs.gcadapter-oc-kmod
- linuxPackages_testing_bcachefs.hid-nintendo
- linuxPackages_testing_bcachefs.hyperv-daemons
- linuxPackages_testing_bcachefs.intel-speed-select
- linuxPackages_testing_bcachefs.isgx
- linuxPackages_testing_bcachefs.it87
- linuxPackages_testing_bcachefs.jool
- linux_testing_bcachefs (linuxPackages_testing_bcachefs.kernel)
- linuxPackages_testing_bcachefs.kvmfr
- linuxPackages_testing_bcachefs.lttng-modules
- linuxPackages_testing_bcachefs.mba6x_bl
- linuxPackages_testing_bcachefs.mbp2018-bridge-drv
- linuxPackages_testing_bcachefs.mwprocapture
- linuxPackages_testing_bcachefs.netatop
- linuxPackages_testing_bcachefs.nvidia_x11_beta
- linuxPackages_testing_bcachefs.nvidiabl
- linuxPackages_testing_bcachefs.oci-seccomp-bpf-hook
- linuxPackages_testing_bcachefs.openrazer
- linuxPackages_testing_bcachefs.perf
- linuxPackages_testing_bcachefs.ply
- linuxPackages_testing_bcachefs.r8168
- linuxPackages_testing_bcachefs.rtl8188eus-aircrack
- linuxPackages_testing_bcachefs.rtl8192eu
- linuxPackages_testing_bcachefs.rtl8812au
- linuxPackages_testing_bcachefs.rtl8814au
- linuxPackages_testing_bcachefs.rtl8821au
- linuxPackages_testing_bcachefs.rtl8821ce
- linuxPackages_testing_bcachefs.rtl8821cu
- linuxPackages_testing_bcachefs.rtl88x2bu
- linuxPackages_testing_bcachefs.rtl88xxau-aircrack
- linuxPackages_testing_bcachefs.rtw88 (linuxPackages_testing_bcachefs.rtlwifi_new)
- linuxPackages_testing_bcachefs.rtw89
- linuxPackages_testing_bcachefs.sysdig
- linuxPackages_testing_bcachefs.system76
- linuxPackages_testing_bcachefs.system76-acpi
- linuxPackages_testing_bcachefs.system76-io
- linuxPackages_testing_bcachefs.systemtap
- linuxPackages_testing_bcachefs.tmon
- linuxPackages_testing_bcachefs.tp_smapi
- linuxPackages_testing_bcachefs.turbostat
- linuxPackages_testing_bcachefs.tuxedo-keyboard
- linuxPackages_testing_bcachefs.usbip
- linuxPackages_testing_bcachefs.v4l2loopback
- linuxPackages_testing_bcachefs.v86d
- linuxPackages_testing_bcachefs.veikk-linux-driver
- linuxPackages_testing_bcachefs.vendor-reset
- linuxPackages_testing_bcachefs.vhba
- linuxPackages_testing_bcachefs.virtualbox
- linuxPackages_testing_bcachefs.x86_energy_perf_policy
- linuxPackages_testing_bcachefs.xpadneo
- linuxPackages_testing_bcachefs.zenpower
- linuxPackages_testing_bcachefs.zfs (linuxPackages_testing_bcachefs.zfsStable ,linuxPackages_testing_bcachefs.zfsUnstable)
