From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_latest: update to 5.12
Date: Mon, 24 May 2021 20:26:30 +0000
Message-ID: <124281.c847312387@nixpkgs.nixlore.dev>
In-Reply-To: <124281@nixpkgs.nixlore.dev>
References: <124281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124281#issuecomment-847312387
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124281` at 29f98ad1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  58 packages marked as broken and skipped:

- linuxPackages_latest-libre.acpi_call
- linuxPackages_latest-libre.akvcam
- linuxPackages_latest-libre.anbox
- linuxPackages_latest-libre.batman_adv
- linuxPackages_latest-libre.bcc
- linuxPackages_latest-libre.can-isotp
- linuxPackages_latest-libre.cryptodev
- linuxPackages_latest-libre.ddcci-driver
- linuxPackages_latest-libre.digimend
- linuxPackages_latest-libre.dpdk
- ...

  6 packages failed to build:

- linuxPackages_latest.hyperv-daemons <https://gist.github.com/39baec0bc00290c8bccd32d03df194b8>
- linuxPackages_latest.mwprocapture <https://gist.github.com/700e4aabadbc46c66ee5324c593f6c54>
- linuxPackages_latest.mxu11x0 <https://gist.github.com/5f457ec2e83534b89a4773974229196c>
- linuxPackages_latest.openafs <https://gist.github.com/17acdfb7990104395c57c92885d4ac23> (linuxPackages_latest.openafs_1_8)
- linuxPackages_latest.openafs_1_9 <https://gist.github.com/a2dad26ca14c2dc1ee746efbe75f968b>
- linuxPackages_latest.tuxedo-keyboard <https://gist.github.com/b5fece451add4f6261b9c41bc0894491>

  1 package skipped due to time constraints:

- linuxPackages_latest.dpdk

  39 packages built successfully:

- bpftools
- linuxPackages_latest-libre.cpupower
- linuxPackages_latest-libre.hyperv-daemons
- linuxPackages_latest-libre.perf
- linuxPackages_latest-libre.tmon
- linuxPackages_latest-libre.usbip
- linuxPackages_latest.acpi_call
- linuxPackages_latest.akvcam
- linuxPackages_latest.batman_adv
- linuxPackages_latest.bcc
- linuxPackages_latest.can-isotp
- linuxPackages_latest.cpupower
- linuxPackages_latest.cryptodev
- linuxPackages_latest.ddcci-driver
- linuxPackages_latest.digimend
- linuxPackages_latest.ena
- linuxPackages_latest.fwts-efi-runtime
- linuxPackages_latest.gcadapter-oc-kmod
- linuxPackages_latest.hid-nintendo
- linuxPackages_latest.jool
- linux_latest (linuxPackages_latest.kernel)
- linuxPackages_latest.mba6x_bl
- linuxPackages_latest.mbp2018-bridge-drv
- linuxPackages_latest.netatop
- linuxPackages_latest.oci-seccomp-bpf-hook
- linuxPackages_latest.openrazer
- linuxPackages_latest.perf
- linuxPackages_latest.r8168
- linuxPackages_latest.rtl8812au
- linuxPackages_latest.rtl8821cu
- linuxPackages_latest.rtl88x2bu
- linuxPackages_latest.rtw88 (linuxPackages_latest.rtlwifi_new)
- linuxPackages_latest.systemtap
- linuxPackages_latest.tmon
- linuxPackages_latest.usbip
- linuxPackages_latest.v4l2loopback
- linuxPackages_latest.vhba
- linuxPackages_latest.xpadneo
- linuxPackages_latest.zfsUnstable

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 124281` at 29f98ad1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  91 packages marked as broken and skipped:

- linuxPackages_latest-libre.acpi_call
- linuxPackages_latest-libre.akvcam
- linuxPackages_latest-libre.amdgpu-pro
- linuxPackages_latest-libre.anbox
- linuxPackages_latest-libre.asus-wmi-sensors
- linuxPackages_latest-libre.batman_adv
- linuxPackages_latest-libre.bbswitch
- linuxPackages_latest-libre.bcc
- linuxPackages_latest-libre.bpftrace
- linuxPackages_latest-libre.broadcom_sta
- ...

  5 packages failed to build:

- linuxPackages_latest.amdgpu-pro <https://gist.github.com/5adf625fc6d62d42895a4ad7bec3e779>
- linuxPackages_latest.mwprocapture <https://gist.github.com/db492e6a731e0dc6cdcbbc48710c2410>
- linuxPackages_latest.mxu11x0 <https://gist.github.com/9e6101cf22c8bcdb3215ec3b431ebcc3>
- linuxPackages_latest.nvidia_x11_legacy340 <https://gist.github.com/c9d246af742dc7886de0fa552363c1b1>
- linuxPackages_latest.nvidia_x11_vulkan_beta <https://gist.github.com/d3dda8ad448fb679cc89765ea7e59bc4>

  3 packages skipped due to time constraints:

- linuxPackages_latest.dpdk
- linuxPackages_latest.openafs (linuxPackages_latest.openafs_1_8)
- linuxPackages_latest.openafs_1_9

  77 packages built successfully:

- bpftools
- linuxPackages_latest-libre.cpupower
- linuxPackages_latest-libre.hyperv-daemons
- linuxPackages_latest-libre.intel-speed-select
- linuxPackages_latest-libre.perf
- linuxPackages_latest-libre.ply
- linuxPackages_latest-libre.tmon
- linuxPackages_latest-libre.turbostat
- linuxPackages_latest-libre.usbip
- linuxPackages_latest-libre.x86_energy_perf_policy
- linuxPackages_latest.acpi_call
- linuxPackages_latest.akvcam
- linuxPackages_latest.asus-wmi-sensors
- linuxPackages_latest.batman_adv
- linuxPackages_latest.bbswitch
- linuxPackages_latest.bcc
- linuxPackages_latest.bpftrace
- linuxPackages_latest.broadcom_sta
- linuxPackages_latest.can-isotp
- linuxPackages_latest.chipsec
- linuxPackages_latest.cpupower
- linuxPackages_latest.cryptodev
- linuxPackages_latest.ddcci-driver
- linuxPackages_latest.digimend
- linuxPackages_latest.ena
- linuxPackages_latest.evdi
- linuxPackages_latest.facetimehd
- linuxPackages_latest.fwts-efi-runtime
- linuxPackages_latest.gcadapter-oc-kmod
- linuxPackages_latest.hid-nintendo
- linuxPackages_latest.hyperv-daemons
- linuxPackages_latest.intel-speed-select
- linuxPackages_latest.isgx
- linuxPackages_latest.it87
- linuxPackages_latest.jool
- linux_latest (linuxPackages_latest.kernel)
- linuxPackages_latest.mba6x_bl
- linuxPackages_latest.mbp2018-bridge-drv
- linuxPackages_latest.netatop
- linuxPackages_latest.nvidia_x11
- linuxPackages_latest.nvidia_x11_beta
- linuxPackages_latest.nvidia_x11_legacy390
- linuxPackages_latest.nvidiabl
- linuxPackages_latest.oci-seccomp-bpf-hook
- linuxPackages_latest.openrazer
- linuxPackages_latest.perf
- linuxPackages_latest.ply
- linuxPackages_latest.r8168
- linuxPackages_latest.rtl8192eu
- linuxPackages_latest.rtl8812au
- linuxPackages_latest.rtl8814au
- linuxPackages_latest.rtl8821au
- linuxPackages_latest.rtl8821ce
- linuxPackages_latest.rtl8821cu
- linuxPackages_latest.rtl88x2bu
- linuxPackages_latest.rtl88xxau-aircrack
- linuxPackages_latest.rtw88 (linuxPackages_latest.rtlwifi_new)
- linuxPackages_latest.sysdig
- linuxPackages_latest.system76
- linuxPackages_latest.system76-acpi
- linuxPackages_latest.system76-io
- linuxPackages_latest.systemtap
- linuxPackages_latest.tmon
- linuxPackages_latest.tp_smapi
- linuxPackages_latest.turbostat
- linuxPackages_latest.tuxedo-keyboard
- linuxPackages_latest.usbip
- linuxPackages_latest.v4l2loopback
- linuxPackages_latest.v86d
- linuxPackages_latest.vendor-reset
- linuxPackages_latest.vhba
- linuxPackages_latest.virtualbox
- linuxPackages_latest.virtualboxGuestAdditions
- linuxPackages_latest.x86_energy_perf_policy
- linuxPackages_latest.xpadneo
- linuxPackages_latest.zenpower
- linuxPackages_latest.zfsUnstable

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
