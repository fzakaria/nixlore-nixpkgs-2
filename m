From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux_lqx: init at 5.9.15
Date: Tue, 22 Dec 2020 09:39:22 +0000
Message-ID: <107148.c749448894@nixpkgs.nixlore.dev>
In-Reply-To: <107148@nixpkgs.nixlore.dev>
References: <107148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107148#issuecomment-749448894
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107148` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- linuxPackages_lqx.ixgbevf
- linuxPackages_lqx.lttng-modules
- linuxPackages_lqx.ndiswrapper
- linuxPackages_lqx.nvidia_x11_legacy304
- linuxPackages_lqx.phc-intel
- linuxPackages_lqx.rtl8723bs
- linuxPackages_lqx.sch_cake
- linuxPackages_lqx.tbs

  15 packages failed to build:

- linuxPackages_lqx.amdgpu-pro
- linuxPackages_lqx.anbox
- linuxPackages_lqx.broadcom_sta
- linuxPackages_lqx.chipsec
- linuxPackages_lqx.cryptodev
- linuxPackages_lqx.dpdk
- linuxPackages_lqx.mwprocapture
- linuxPackages_lqx.mxu11x0
- linuxPackages_lqx.nvidia_x11_legacy340
- linuxPackages_lqx.nvidia_x11_legacy390
- linuxPackages_lqx.oci-seccomp-bpf-hook
- linuxPackages_lqx.rtl8814au
- linuxPackages_lqx.rtl8821au
- linuxPackages_lqx.rtl88xxau-aircrack
- linuxPackages_lqx.rtlwifi_new

  61 packages built:

- linuxPackages_lqx.acpi_call
- linuxPackages_lqx.akvcam
- linuxPackages_lqx.asus-wmi-sensors
- linuxPackages_lqx.batman_adv
- linuxPackages_lqx.bbswitch
- linuxPackages_lqx.bcc
- linuxPackages_lqx.bpftrace
- linuxPackages_lqx.can-isotp
- linuxPackages_lqx.cpupower
- linuxPackages_lqx.ddcci-driver
- linuxPackages_lqx.digimend
- linuxPackages_lqx.ena
- linuxPackages_lqx.evdi
- linuxPackages_lqx.facetimehd
- linuxPackages_lqx.fwts-efi-runtime
- linuxPackages_lqx.gcadapter-oc-kmod
- linuxPackages_lqx.hyperv-daemons
- linuxPackages_lqx.intel-speed-select
- linuxPackages_lqx.it87
- linuxPackages_lqx.jool
- linux_lqx (linuxPackages_lqx.kernel)
- linuxPackages_lqx.mba6x_bl
- linuxPackages_lqx.netatop
- linuxPackages_lqx.nvidia_x11
- linuxPackages_lqx.nvidia_x11_beta
- linuxPackages_lqx.nvidia_x11_vulkan_beta
- linuxPackages_lqx.nvidiabl
- linuxPackages_lqx.odp-dpdk
- linuxPackages_lqx.openafs (linuxPackages_lqx.openafs_1_8)
- linuxPackages_lqx.openafs_1_9
- linuxPackages_lqx.openrazer
- linuxPackages_lqx.perf
- linuxPackages_lqx.pktgen
- linuxPackages_lqx.ply
- linuxPackages_lqx.r8125
- linuxPackages_lqx.r8168
- linuxPackages_lqx.rtl8192eu
- linuxPackages_lqx.rtl8812au
- linuxPackages_lqx.rtl8821ce
- linuxPackages_lqx.rtl8821cu
- linuxPackages_lqx.rtl88x2bu
- linuxPackages_lqx.stdenv
- linuxPackages_lqx.sysdig
- linuxPackages_lqx.system76
- linuxPackages_lqx.system76-acpi
- linuxPackages_lqx.system76-io
- linuxPackages_lqx.systemtap
- linuxPackages_lqx.tmon
- linuxPackages_lqx.tp_smapi
- linuxPackages_lqx.turbostat
- linuxPackages_lqx.tuxedo-keyboard
- linuxPackages_lqx.usbip
- linuxPackages_lqx.v4l2loopback
- linuxPackages_lqx.v86d
- linuxPackages_lqx.vhba
- linuxPackages_lqx.virtualbox
- linuxPackages_lqx.virtualboxGuestAdditions
- linuxPackages_lqx.x86_energy_perf_policy
- linuxPackages_lqx.xpadneo
- linuxPackages_lqx.zenpower
- linuxPackages_lqx.zfs (linuxPackages_lqx.zfsStable ,linuxPackages_lqx.zfsUnstable)

@timokau I think Marvin got confused. The PR is reviewed and should now be waiting on a merger. Could it be because I "reviewed" my own PR and it therefore didn't catch @andresilva's review? Or do they need to set needs_merger manually?

Btw, you should get your membership fixed @andresilva, I can't even re-request a review from you.
