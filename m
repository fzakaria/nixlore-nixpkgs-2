From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_lqx: 5.11.18 -> 5.11.19
Date: Sun, 09 May 2021 18:15:05 +0000
Message-ID: <122363.c835856641@nixpkgs.nixlore.dev>
In-Reply-To: <122363@nixpkgs.nixlore.dev>
References: <122363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122363#issuecomment-835856641
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122363` at 0f4f1ae3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- linuxPackages_lqx.ixgbevf
- linuxPackages_lqx.lttng-modules
- linuxPackages_lqx.ndiswrapper
- linuxPackages_lqx.nvidia_x11_legacy304
- linuxPackages_lqx.phc-intel
- linuxPackages_lqx.r8125
- linuxPackages_lqx.rtl8723bs
- linuxPackages_lqx.sch_cake
- linuxPackages_lqx.tbs

  12 packages failed to build:

- linuxPackages_lqx.amdgpu-pro <https://gist.github.com/19bafc7b2a4da62a5ee74b03e99b2c4b>
- linuxPackages_lqx.anbox <https://gist.github.com/4270d10ebd72e9d90a3c57a791875c22>
- linuxPackages_lqx.ena <https://gist.github.com/0d89bdf3bef6558012a321053955cf82>
- linuxPackages_lqx.mbp2018-bridge-drv <https://gist.github.com/90d41444a5e29f6272bb4fa02b3ea605>
- linuxPackages_lqx.mwprocapture <https://gist.github.com/9173e3499df729c62baf35619292f5bf>
- linuxPackages_lqx.mxu11x0 <https://gist.github.com/0916a775ee47cc9901e87f01e4dad5c7>
- linuxPackages_lqx.nvidia_x11_legacy340 <https://gist.github.com/4f298aeb1a3ed87ab54a073776c39193>
- linuxPackages_lqx.nvidia_x11_vulkan_beta <https://gist.github.com/e9cf6abcf2f604c45f2d817ebb97eb46>
- linuxPackages_lqx.rtl8192eu <https://gist.github.com/829f94fadccdf6a7c6e6dc9e5f65326e>
- linuxPackages_lqx.rtl8814au <https://gist.github.com/7f43e99c173b06771e71ae03f17c61d4>
- linuxPackages_lqx.rtl8821au <https://gist.github.com/54b3f50d0139523b9676149158a6aeac>
- linuxPackages_lqx.virtualboxGuestAdditions <https://gist.github.com/f5eafb971e8ab84653e5555950f1be90>

  3 packages skipped due to time constraints:

- linuxPackages_lqx.dpdk
- linuxPackages_lqx.openafs (linuxPackages_lqx.openafs_1_8)
- linuxPackages_lqx.openafs_1_9

  61 packages built successfully:

- linuxPackages_lqx.acpi_call
- linuxPackages_lqx.akvcam
- linuxPackages_lqx.asus-wmi-sensors
- linuxPackages_lqx.batman_adv
- linuxPackages_lqx.bbswitch
- linuxPackages_lqx.bcc
- linuxPackages_lqx.bpftrace
- linuxPackages_lqx.broadcom_sta
- linuxPackages_lqx.can-isotp
- linuxPackages_lqx.chipsec
- linuxPackages_lqx.cpupower
- linuxPackages_lqx.cryptodev
- linuxPackages_lqx.ddcci-driver
- linuxPackages_lqx.digimend
- linuxPackages_lqx.evdi
- linuxPackages_lqx.facetimehd
- linuxPackages_lqx.fwts-efi-runtime
- linuxPackages_lqx.gcadapter-oc-kmod
- linuxPackages_lqx.hyperv-daemons
- linuxPackages_lqx.intel-speed-select
- linuxPackages_lqx.isgx
- linuxPackages_lqx.it87
- linuxPackages_lqx.jool
- linux_lqx (linuxPackages_lqx.kernel)
- linuxPackages_lqx.mba6x_bl
- linuxPackages_lqx.netatop
- linuxPackages_lqx.nvidia_x11
- linuxPackages_lqx.nvidia_x11_beta
- linuxPackages_lqx.nvidia_x11_legacy390
- linuxPackages_lqx.nvidiabl
- linuxPackages_lqx.oci-seccomp-bpf-hook
- linuxPackages_lqx.openrazer
- linuxPackages_lqx.perf
- linuxPackages_lqx.ply
- linuxPackages_lqx.r8168
- linuxPackages_lqx.rtl8812au
- linuxPackages_lqx.rtl8821ce
- linuxPackages_lqx.rtl8821cu
- linuxPackages_lqx.rtl88x2bu
- linuxPackages_lqx.rtl88xxau-aircrack
- linuxPackages_lqx.rtw88 (linuxPackages_lqx.rtlwifi_new)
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
- linuxPackages_lqx.vendor-reset
- linuxPackages_lqx.vhba
- linuxPackages_lqx.virtualbox
- linuxPackages_lqx.x86_energy_perf_policy
- linuxPackages_lqx.xpadneo
- linuxPackages_lqx.zenpower
- linuxPackages_lqx.zfs (linuxPackages_lqx.zfsStable)
- linuxPackages_lqx.zfsUnstable

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
