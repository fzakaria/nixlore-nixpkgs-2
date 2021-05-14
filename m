From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: 5.12.3 -> 5.12.4
Date: Fri, 14 May 2021 15:53:09 +0000
Message-ID: <122990.c841331544@nixpkgs.nixlore.dev>
In-Reply-To: <122990@nixpkgs.nixlore.dev>
References: <122990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122990#issuecomment-841331544
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122990` at fa546574 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- linuxPackages_5_12.anbox
- linuxPackages_5_12.evdi
- linuxPackages_5_12.lttng-modules
- linuxPackages_5_12.r8125
- linuxPackages_5_12.rtl8192eu
- linuxPackages_5_12.rtl8723bs
- linuxPackages_5_12.sch_cake
- linuxPackages_5_12.zfs
- linuxPackages_5_12.zfsStable

  9 packages failed to build:

- linuxPackages_5_12.ena <https://gist.github.com/eaa2f18356a110a07ae1b79d5b8fc508>
- linuxPackages_5_12.mwprocapture <https://gist.github.com/b7bd23ad1007931901e8d23f1db9e193>
- linuxPackages_5_12.mxu11x0 <https://gist.github.com/554637e4c06b0875048f8a1c789d08de>
- linuxPackages_5_12.openafs <https://gist.github.com/aad58a6ae8c77f90b8916c168d74e318> (linuxPackages_5_12.openafs_1_8)
- linuxPackages_5_12.openafs_1_9 <https://gist.github.com/e71f4cf14091c11a1cfe981dfc97eaee>
- linuxPackages_5_12.rtl8821ce <https://gist.github.com/5d95985215007db3f7b1ce41c3116c46>
- linuxPackages_5_12.rtl8821cu <https://gist.github.com/3c02838b5883f4c09edd6d90f4eddcf2>
- linuxPackages_5_12.rtl88x2bu <https://gist.github.com/bad629ef789494d03bdb8f2cf93a917d>
- linuxPackages_5_12.tuxedo-keyboard <https://gist.github.com/2a028d62e808d110e91bb1be80fdb529>

  1 package skipped due to time constraints:

- linuxPackages_5_12.dpdk

  30 packages built successfully:

- linuxPackages_5_12.acpi_call
- linuxPackages_5_12.akvcam
- linuxPackages_5_12.batman_adv
- linuxPackages_5_12.bcc
- linuxPackages_5_12.can-isotp
- linuxPackages_5_12.cpupower
- linuxPackages_5_12.cryptodev
- linuxPackages_5_12.ddcci-driver
- linuxPackages_5_12.digimend
- linuxPackages_5_12.fwts-efi-runtime
- linuxPackages_5_12.gcadapter-oc-kmod
- linuxPackages_5_12.hyperv-daemons
- linuxPackages_5_12.jool
- linux_5_12 (linuxPackages_5_12.kernel)
- linuxPackages_5_12.mba6x_bl
- linuxPackages_5_12.mbp2018-bridge-drv
- linuxPackages_5_12.netatop
- linuxPackages_5_12.oci-seccomp-bpf-hook
- linuxPackages_5_12.openrazer
- linuxPackages_5_12.perf
- linuxPackages_5_12.r8168
- linuxPackages_5_12.rtl8812au
- linuxPackages_5_12.rtw88 (linuxPackages_5_12.rtlwifi_new)
- linuxPackages_5_12.systemtap
- linuxPackages_5_12.tmon
- linuxPackages_5_12.usbip
- linuxPackages_5_12.v4l2loopback
- linuxPackages_5_12.vhba
- linuxPackages_5_12.xpadneo
- linuxPackages_5_12.zfsUnstable

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122990` at fa546574 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages marked as broken and skipped:

- linuxPackages_5_12.anbox
- linuxPackages_5_12.ixgbevf
- linuxPackages_5_12.lttng-modules
- linuxPackages_5_12.ndiswrapper
- linuxPackages_5_12.phc-intel
- linuxPackages_5_12.r8125
- linuxPackages_5_12.rtl8723bs
- linuxPackages_5_12.sch_cake
- linuxPackages_5_12.tbs
- linuxPackages_5_12.zfs
- ...

  12 packages failed to build:

- linuxPackages_5_12.amdgpu-pro <https://gist.github.com/dc4a91a76ed7cc7a790d47fdb7f50ba8>
- linuxPackages_5_12.ena <https://gist.github.com/938e951eea175088653a159e43f93fb7>
- linuxPackages_5_12.mwprocapture <https://gist.github.com/c8e9b0471530c564d3cfc4a77eb486b4>
- linuxPackages_5_12.mxu11x0 <https://gist.github.com/d13026e34e7b54d15e8798347ae9ba44>
- linuxPackages_5_12.nvidia_x11_legacy340 <https://gist.github.com/9adf1e39916cfeff75048e952a1692c7>
- linuxPackages_5_12.nvidia_x11_vulkan_beta <https://gist.github.com/3a053a2915e3dce546f59338f3f44425>
- linuxPackages_5_12.rtl8814au <https://gist.github.com/f798f8949e20d32d72ef2197fa4cc2c7>
- linuxPackages_5_12.rtl8821au <https://gist.github.com/2f70d686395e5e82500d48b8eae9ea13>
- linuxPackages_5_12.rtl8821cu <https://gist.github.com/b3c4555c059d7c4f9173b19123b101cb>
- linuxPackages_5_12.rtl88x2bu <https://gist.github.com/c0952af13e277171103978be761cda9f>
- linuxPackages_5_12.rtl88xxau-aircrack <https://gist.github.com/87a9e9789353defd935a4c9f9317cb95>
- linuxPackages_5_12.virtualboxGuestAdditions <https://gist.github.com/16dec1166924a8151d0e379dda6e10e1>

  3 packages skipped due to time constraints:

- linuxPackages_5_12.dpdk
- linuxPackages_5_12.openafs (linuxPackages_5_12.openafs_1_8)
- linuxPackages_5_12.openafs_1_9

  59 packages built successfully:

- linuxPackages_5_12.acpi_call
- linuxPackages_5_12.akvcam
- linuxPackages_5_12.asus-wmi-sensors
- linuxPackages_5_12.batman_adv
- linuxPackages_5_12.bbswitch
- linuxPackages_5_12.bcc
- linuxPackages_5_12.bpftrace
- linuxPackages_5_12.broadcom_sta
- linuxPackages_5_12.can-isotp
- linuxPackages_5_12.chipsec
- linuxPackages_5_12.cpupower
- linuxPackages_5_12.cryptodev
- linuxPackages_5_12.ddcci-driver
- linuxPackages_5_12.digimend
- linuxPackages_5_12.evdi
- linuxPackages_5_12.facetimehd
- linuxPackages_5_12.fwts-efi-runtime
- linuxPackages_5_12.gcadapter-oc-kmod
- linuxPackages_5_12.hyperv-daemons
- linuxPackages_5_12.intel-speed-select
- linuxPackages_5_12.isgx
- linuxPackages_5_12.it87
- linuxPackages_5_12.jool
- linux_5_12 (linuxPackages_5_12.kernel)
- linuxPackages_5_12.mba6x_bl
- linuxPackages_5_12.mbp2018-bridge-drv
- linuxPackages_5_12.netatop
- linuxPackages_5_12.nvidia_x11
- linuxPackages_5_12.nvidia_x11_beta
- linuxPackages_5_12.nvidia_x11_legacy390
- linuxPackages_5_12.nvidiabl
- linuxPackages_5_12.oci-seccomp-bpf-hook
- linuxPackages_5_12.openrazer
- linuxPackages_5_12.perf
- linuxPackages_5_12.ply
- linuxPackages_5_12.r8168
- linuxPackages_5_12.rtl8192eu
- linuxPackages_5_12.rtl8812au
- linuxPackages_5_12.rtl8821ce
- linuxPackages_5_12.rtw88 (linuxPackages_5_12.rtlwifi_new)
- linuxPackages_5_12.sysdig
- linuxPackages_5_12.system76
- linuxPackages_5_12.system76-acpi
- linuxPackages_5_12.system76-io
- linuxPackages_5_12.systemtap
- linuxPackages_5_12.tmon
- linuxPackages_5_12.tp_smapi
- linuxPackages_5_12.turbostat
- linuxPackages_5_12.tuxedo-keyboard
- linuxPackages_5_12.usbip
- linuxPackages_5_12.v4l2loopback
- linuxPackages_5_12.v86d
- linuxPackages_5_12.vendor-reset
- linuxPackages_5_12.vhba
- linuxPackages_5_12.virtualbox
- linuxPackages_5_12.x86_energy_perf_policy
- linuxPackages_5_12.xpadneo
- linuxPackages_5_12.zenpower
- linuxPackages_5_12.zfsUnstable

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
