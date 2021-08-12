From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_5_12: remove
Date: Thu, 12 Aug 2021 07:29:29 +0000
Message-ID: <133587.c897413053@nixpkgs.nixlore.dev>
In-Reply-To: <133587@nixpkgs.nixlore.dev>
References: <133587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133587#issuecomment-897413053
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133587` at 957f0485 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages failed to build:

- linuxPackages_latest_hardened.anbox <https://gist.github.com/2c778d80587afb849557a2b6bf018f71>
- linuxPackages_latest_hardened.evdi <https://gist.github.com/b7d89814e56db22a67f005ae4b08a305>
- linuxPackages_latest_hardened.mwprocapture <https://gist.github.com/d10bfd788fd56c0fc3d14ca8efedbdbc>
- linuxPackages_latest_hardened.mxu11x0 <https://gist.github.com/8d9c4fd65065d0ce5eef1a090c31b2eb>
- linuxPackages_latest_hardened.openafs <https://gist.github.com/8710f0fe213ced58548be839bb8d9983> (linuxPackages_latest_hardened.openafs_1_8)
- linuxPackages_latest_hardened.openafs_1_9 <https://gist.github.com/69449327b7673e2a33257f396206ca12>
- linuxPackages_latest_hardened.rtl8192eu <https://gist.github.com/122930054374822909383c2d93da2a33>
- linuxPackages_latest_hardened.rtl8723bs <https://gist.github.com/c41c46f96c1b38ef9980ea1d054329a6>
- linuxPackages_latest_hardened.rtl8812au <https://gist.github.com/1a0bf5b7d0add2f93445d2d5095b4a97>
- linuxPackages_latest_hardened.rtl8821ce <https://gist.github.com/6aba7635c01137be4e02710922e0197a>
- linuxPackages_latest_hardened.sch_cake <https://gist.github.com/ccedf2ea3f81070ecd580991c16c6886>
- linuxPackages_latest_hardened.tuxedo-keyboard <https://gist.github.com/18df2f82ad048e0594ac4f73e5a69d7e>

  40 packages built successfully:

- linuxPackages_latest_hardened.acpi_call
- linuxPackages_latest_hardened.akvcam
- linuxPackages_latest_hardened.apfs
- linuxPackages_latest_hardened.batman_adv
- linuxPackages_latest_hardened.bcc
- linuxPackages_latest_hardened.can-isotp
- linuxPackages_latest_hardened.cpupower
- linuxPackages_latest_hardened.cryptodev
- linuxPackages_latest_hardened.ddcci-driver
- linuxPackages_latest_hardened.digimend
- linuxPackages_latest_hardened.dpdk-kmods
- linuxPackages_latest_hardened.ena
- linuxPackages_latest_hardened.fwts-efi-runtime
- linuxPackages_latest_hardened.gcadapter-oc-kmod
- linuxPackages_latest_hardened.hid-nintendo
- linuxPackages_latest_hardened.hyperv-daemons
- linuxPackages_latest_hardened.jool
- linux_latest_hardened (linuxPackages_latest_hardened.kernel)
- linuxPackages_latest_hardened.lttng-modules
- linuxPackages_latest_hardened.mba6x_bl
- linuxPackages_latest_hardened.mbp2018-bridge-drv
- linuxPackages_latest_hardened.netatop
- linuxPackages_latest_hardened.oci-seccomp-bpf-hook
- linuxPackages_latest_hardened.openrazer
- linuxPackages_latest_hardened.perf
- linuxPackages_latest_hardened.r8125
- linuxPackages_latest_hardened.r8168
- linuxPackages_latest_hardened.rtl8821cu
- linuxPackages_latest_hardened.rtl88x2bu
- linuxPackages_latest_hardened.rtw88 (linuxPackages_latest_hardened.rtlwifi_new)
- linuxPackages_latest_hardened.rtw89
- linuxPackages_latest_hardened.systemtap
- linuxPackages_latest_hardened.tmon
- linuxPackages_latest_hardened.usbip
- linuxPackages_latest_hardened.v4l2loopback
- linuxPackages_latest_hardened.veikk-linux-driver
- linuxPackages_latest_hardened.vhba
- linuxPackages_latest_hardened.xmm7360-pci
- linuxPackages_latest_hardened.xpadneo
- linuxPackages_latest_hardened.zfs (linuxPackages_latest_hardened.zfsStable ,linuxPackages_latest_hardened.zfsUnstable)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 133587` at 957f0485 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages failed to build:

- linuxPackages_latest_hardened.amdgpu-pro <https://gist.github.com/238b99ca15a282443344943798abd7f8>
- linuxPackages_latest_hardened.anbox <https://gist.github.com/680de73b7617718e1a17f80937d15ad0>
- linuxPackages_latest_hardened.ixgbevf <https://gist.github.com/caa3cd48d0d64abf57506842b8a533a9>
- linuxPackages_latest_hardened.mxu11x0 <https://gist.github.com/f63aaf7f60ff6f5d97b393c8209d9d73>
- linuxPackages_latest_hardened.ndiswrapper <https://gist.github.com/acff2518a2888a9046122d6758af469d>
- linuxPackages_latest_hardened.nvidia_x11_legacy340 <https://gist.github.com/072b76acf4de2f084cd74984a8fe6813>
- linuxPackages_latest_hardened.openafs <https://gist.github.com/f2f0697c88322d9d2feaa2ab1c1f6958> (linuxPackages_latest_hardened.openafs_1_8)
- linuxPackages_latest_hardened.openafs_1_9 <https://gist.github.com/4e3d450c297006c8d9c3489ebcb219b8>
- linuxPackages_latest_hardened.phc-intel <https://gist.github.com/1c59ea29bbb00afef42b9a78b95c72f8>
- linuxPackages_latest_hardened.rtl8723bs <https://gist.github.com/7ee0bb7c05809bdbe38573dd9544648c>
- linuxPackages_latest_hardened.rtl8812au <https://gist.github.com/3725e5d5a667143b309e16e0d8ce3383>
- linuxPackages_latest_hardened.sch_cake <https://gist.github.com/1986b179a50bde331e0993399cee168e>
- linuxPackages_latest_hardened.tbs <https://gist.github.com/9059b5ba93a19eb7c7b094fad5cc32fc>

  1 package skipped due to time constraints:

- linuxPackages_latest_hardened.sysdig

  76 packages built successfully:

- linuxPackages_latest_hardened.acpi_call
- linuxPackages_latest_hardened.akvcam
- linuxPackages_latest_hardened.apfs
- linuxPackages_latest_hardened.asus-wmi-sensors
- linuxPackages_latest_hardened.batman_adv
- linuxPackages_latest_hardened.bbswitch
- linuxPackages_latest_hardened.bcc
- linuxPackages_latest_hardened.bpftrace
- linuxPackages_latest_hardened.broadcom_sta
- linuxPackages_latest_hardened.can-isotp
- linuxPackages_latest_hardened.chipsec
- linuxPackages_latest_hardened.cpupower
- linuxPackages_latest_hardened.cryptodev
- linuxPackages_latest_hardened.ddcci-driver
- linuxPackages_latest_hardened.digimend
- linuxPackages_latest_hardened.dpdk-kmods
- linuxPackages_latest_hardened.ena
- linuxPackages_latest_hardened.evdi
- linuxPackages_latest_hardened.facetimehd
- linuxPackages_latest_hardened.fwts-efi-runtime
- linuxPackages_latest_hardened.gcadapter-oc-kmod
- linuxPackages_latest_hardened.hid-nintendo
- linuxPackages_latest_hardened.hyperv-daemons
- linuxPackages_latest_hardened.intel-speed-select
- linuxPackages_latest_hardened.isgx
- linuxPackages_latest_hardened.it87
- linuxPackages_latest_hardened.jool
- linux_latest_hardened (linuxPackages_latest_hardened.kernel)
- linuxPackages_latest_hardened.kvmfr
- linuxPackages_latest_hardened.lttng-modules
- linuxPackages_latest_hardened.mba6x_bl
- linuxPackages_latest_hardened.mbp2018-bridge-drv
- linuxPackages_latest_hardened.mwprocapture
- linuxPackages_latest_hardened.netatop
- linuxPackages_latest_hardened.nvidia_x11
- linuxPackages_latest_hardened.nvidia_x11_beta
- linuxPackages_latest_hardened.nvidia_x11_legacy390
- linuxPackages_latest_hardened.nvidia_x11_vulkan_beta
- linuxPackages_latest_hardened.nvidiabl
- linuxPackages_latest_hardened.oci-seccomp-bpf-hook
- linuxPackages_latest_hardened.openrazer
- linuxPackages_latest_hardened.perf
- linuxPackages_latest_hardened.ply
- linuxPackages_latest_hardened.r8125
- linuxPackages_latest_hardened.r8168
- linuxPackages_latest_hardened.rtl8188eus-aircrack
- linuxPackages_latest_hardened.rtl8192eu
- linuxPackages_latest_hardened.rtl8814au
- linuxPackages_latest_hardened.rtl8821au
- linuxPackages_latest_hardened.rtl8821ce
- linuxPackages_latest_hardened.rtl8821cu
- linuxPackages_latest_hardened.rtl88x2bu
- linuxPackages_latest_hardened.rtl88xxau-aircrack
- linuxPackages_latest_hardened.rtw88 (linuxPackages_latest_hardened.rtlwifi_new)
- linuxPackages_latest_hardened.rtw89
- linuxPackages_latest_hardened.system76
- linuxPackages_latest_hardened.system76-acpi
- linuxPackages_latest_hardened.system76-io
- linuxPackages_latest_hardened.systemtap
- linuxPackages_latest_hardened.tmon
- linuxPackages_latest_hardened.tp_smapi
- linuxPackages_latest_hardened.turbostat
- linuxPackages_latest_hardened.tuxedo-keyboard
- linuxPackages_latest_hardened.usbip
- linuxPackages_latest_hardened.v4l2loopback
- linuxPackages_latest_hardened.v86d
- linuxPackages_latest_hardened.veikk-linux-driver
- linuxPackages_latest_hardened.vendor-reset
- linuxPackages_latest_hardened.vhba
- linuxPackages_latest_hardened.virtualbox
- linuxPackages_latest_hardened.virtualboxGuestAdditions
- linuxPackages_latest_hardened.x86_energy_perf_policy
- linuxPackages_latest_hardened.xmm7360-pci
- linuxPackages_latest_hardened.xpadneo
- linuxPackages_latest_hardened.zenpower
- linuxPackages_latest_hardened.zfs (linuxPackages_latest_hardened.zfsStable ,linuxPackages_latest_hardened.zfsUnstable)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
