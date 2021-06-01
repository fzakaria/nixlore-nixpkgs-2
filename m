From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod: 5.12.7 -> 5.12.8
Date: Tue, 01 Jun 2021 08:00:06 +0000
Message-ID: <124840.c851915177@nixpkgs.nixlore.dev>
In-Reply-To: <124840@nixpkgs.nixlore.dev>
References: <124840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124840#issuecomment-851915177
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 124840` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

12 packages marked as broken and skipped:

- linuxPackages_xanmod.anbox
- linuxPackages_xanmod.ixgbevf
- linuxPackages_xanmod.lttng-modules
- linuxPackages_xanmod.mxu11x0
- linuxPackages_xanmod.ndiswrapper
- linuxPackages_xanmod.phc-intel
- linuxPackages_xanmod.r8125
- linuxPackages_xanmod.rtl8723bs
- linuxPackages_xanmod.sch_cake
- linuxPackages_xanmod.tbs
- linuxPackages_xanmod.zfs
- linuxPackages_xanmod.zfsStable

  3 packages failed to build and already failed to build on hydra master:

- linuxPackages_xanmod.openafs: log was empty
- linuxPackages_xanmod.openafs_1_9: log was empty
- linuxPackages_xanmod.perf: log was empty

  40 packages failed to build and are new build failures:

- linuxPackages_xanmod.acpi_call: plain log <https://termbin.com/dek0>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/969fd7f9bcfb6af72158150e3f7751ca/raw/index.html>
- linuxPackages_xanmod.amdgpu-pro: log was empty
- linuxPackages_xanmod.batman_adv: log was empty
- linuxPackages_xanmod.bcc: log was empty
- linuxPackages_xanmod.bpftrace: log was empty
- linuxPackages_xanmod.ddcci-driver: log was empty
- linuxPackages_xanmod.dpdk: log was empty
- linuxPackages_xanmod.evdi: log was empty
- linuxPackages_xanmod.gcadapter-oc-kmod: log was empty
- linuxPackages_xanmod.mwprocapture: log was empty
- linuxPackages_xanmod.nvidia_x11: log was empty
- linuxPackages_xanmod.nvidia_x11_beta: log was empty
- linuxPackages_xanmod.nvidia_x11_legacy340: log was empty
- linuxPackages_xanmod.nvidia_x11_vulkan_beta: log was empty
- linuxPackages_xanmod.nvidiabl: log was empty
- linuxPackages_xanmod.oci-seccomp-bpf-hook: log was empty
- (linuxPackages_xanmod.openafs_1_8): log was empty
- linuxPackages_xanmod.openrazer: log was empty
- linuxPackages_xanmod.r8168: log was empty
- linuxPackages_xanmod.rtl8192eu: log was empty
- linuxPackages_xanmod.rtl8812au: log was empty
- linuxPackages_xanmod.rtl8814au: log was empty
- linuxPackages_xanmod.rtl8821au: log was empty
- linuxPackages_xanmod.rtl8821ce: log was empty
- linuxPackages_xanmod.rtl8821cu: log was empty
- linuxPackages_xanmod.rtl88x2bu: log was empty
- linuxPackages_xanmod.rtl88xxau-aircrack: log was empty
- linuxPackages_xanmod.rtw88: log was empty
- (linuxPackages_xanmod.rtlwifi_new): log was empty
- linuxPackages_xanmod.sysdig: log was empty
- linuxPackages_xanmod.system76: log was empty
- linuxPackages_xanmod.system76-acpi: log was empty
- linuxPackages_xanmod.system76-io: log was empty
- linuxPackages_xanmod.systemtap: log was empty
- linuxPackages_xanmod.tp_smapi: log was empty
- linuxPackages_xanmod.tuxedo-keyboard: log was empty
- linuxPackages_xanmod.v4l2loopback: log was empty
- linuxPackages_xanmod.v86d: log was empty
- linuxPackages_xanmod.vendor-reset: log was empty
- linuxPackages_xanmod.vhba: log was empty

33 packages built:

- linuxPackages_xanmod.akvcam
- linuxPackages_xanmod.asus-wmi-sensors
- linuxPackages_xanmod.bbswitch
- linuxPackages_xanmod.broadcom_sta
- linuxPackages_xanmod.can-isotp
- linuxPackages_xanmod.chipsec
- linuxPackages_xanmod.cpupower
- linuxPackages_xanmod.cryptodev
- linuxPackages_xanmod.digimend
- linuxPackages_xanmod.ena
- linuxPackages_xanmod.facetimehd
- linuxPackages_xanmod.fwts-efi-runtime
- linuxPackages_xanmod.hid-nintendo
- linuxPackages_xanmod.hyperv-daemons
- linuxPackages_xanmod.intel-speed-select
- linuxPackages_xanmod.isgx
- linuxPackages_xanmod.it87
- linuxPackages_xanmod.jool
- linux_xanmod (linuxPackages_xanmod.kernel)
- linuxPackages_xanmod.mba6x_bl
- linuxPackages_xanmod.mbp2018-bridge-drv
- linuxPackages_xanmod.netatop
- linuxPackages_xanmod.nvidia_x11_legacy390
- linuxPackages_xanmod.ply
- linuxPackages_xanmod.tmon
- linuxPackages_xanmod.turbostat
- linuxPackages_xanmod.usbip
- linuxPackages_xanmod.virtualbox
- linuxPackages_xanmod.virtualboxGuestAdditions
- linuxPackages_xanmod.x86_energy_perf_policy
- linuxPackages_xanmod.xpadneo
- linuxPackages_xanmod.zenpower
- linuxPackages_xanmod.zfsUnstable
