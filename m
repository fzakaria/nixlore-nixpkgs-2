From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] linux_5_12: remove
Date: Tue, 17 Aug 2021 14:18:53 +0000
Message-ID: <134298.c900339881@nixpkgs.nixlore.dev>
In-Reply-To: <134298@nixpkgs.nixlore.dev>
References: <134298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134298#issuecomment-900339881
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134298` at aa1af918 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages failed to build:

- linuxPackages_latest_hardened.anbox <https://gist.github.com/c48014dc35457e4c3da0bc6dfeb6f329>
- linuxPackages_latest_hardened.evdi <https://gist.github.com/6811ba9bc6ce9a935f57cb3f6078b7a4>
- linuxPackages_latest_hardened.hyperv-daemons <https://gist.github.com/dcf9111a3abb8f3d227c97af900ef6f4>
- linuxPackages_latest_hardened.lttng-modules <https://gist.github.com/577ab41b248c3fbac7fca7911c810cfe>
- linuxPackages_latest_hardened.mwprocapture <https://gist.github.com/d34e01e17c210a655da9a3117a6739f7>
- linuxPackages_latest_hardened.mxu11x0 <https://gist.github.com/831c0a0ccff17157c8f01dbdf906c6a4>
- linuxPackages_latest_hardened.openafs <https://gist.github.com/5f3fd447b2b29889f68ad24f89b745fe> (linuxPackages_latest_hardened.openafs_1_8)
- linuxPackages_latest_hardened.openafs_1_9 <https://gist.github.com/51348eaecd1c99c1e5e1deb715909e2d>
- linuxPackages_latest_hardened.rtl8192eu <https://gist.github.com/ef0b5fae262bd72a52059764b0e90808>
- linuxPackages_latest_hardened.rtl8723bs <https://gist.github.com/8ed06ceed16176f60970c4356728b44b>
- linuxPackages_latest_hardened.rtl8812au <https://gist.github.com/21582f9b58b7b02ed583413bfeee1c45>
- linuxPackages_latest_hardened.rtl8821ce <https://gist.github.com/3861d06e39d8c632d9d5a101311035e4>
- linuxPackages_latest_hardened.sch_cake <https://gist.github.com/f88e07d0eb43b05036f15b32dc35f5aa>
- linuxPackages_latest_hardened.tuxedo-keyboard <https://gist.github.com/deee0c093419aa0c5320664e6638a734>

  36 packages built successfully:

- linuxPackages_latest_hardened.acpi_call
- linuxPackages_latest_hardened.akvcam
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
- linuxPackages_latest_hardened.jool
- linux_latest_hardened (linuxPackages_latest_hardened.kernel)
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
- linuxPackages_latest_hardened.vhba
- linuxPackages_latest_hardened.xpadneo
- linuxPackages_latest_hardened.zfs (linuxPackages_latest_hardened.zfsStable)
- linuxPackages_latest_hardened.zfsUnstable

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134298` at aa1af918 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages failed to build:

- linuxPackages_latest_hardened.amdgpu-pro <https://gist.github.com/6d4c7c0d7b656b26c13174fd33bced30>
- linuxPackages_latest_hardened.anbox <https://gist.github.com/c401c5c956c121ad6edebee1cd54c779>
- linuxPackages_latest_hardened.ixgbevf <https://gist.github.com/a1eb55ae3411bef34e5e560c259edab6>
- linuxPackages_latest_hardened.lttng-modules <https://gist.github.com/bbe4bff9b0befa8e88ef8d6224af07e9>
- linuxPackages_latest_hardened.mxu11x0 <https://gist.github.com/9214ddd8532c2ebe43b1a88cee29240f>
- linuxPackages_latest_hardened.ndiswrapper <https://gist.github.com/fd8efe8237948983c1485ac64c4278f9>
- linuxPackages_latest_hardened.nvidia_x11_legacy340 <https://gist.github.com/89d5ff917cfdad45fdea7e1b91afc51c>
- linuxPackages_latest_hardened.openafs <https://gist.github.com/2beb882be6d579b2d5e3b47880bf86c8> (linuxPackages_latest_hardened.openafs_1_8)
- linuxPackages_latest_hardened.openafs_1_9 <https://gist.github.com/156f1b1b1bf2bfda8a6d803954b2c94a>
- linuxPackages_latest_hardened.phc-intel <https://gist.github.com/6c8a38ff38c8ca3ef2795e3e9bd814f5>
- linuxPackages_latest_hardened.rtl8723bs <https://gist.github.com/3f2fa6042c99baaafa9b955a013e06b2>
- linuxPackages_latest_hardened.rtl8812au <https://gist.github.com/56d32b0096097843b55b675ad7d1c1a9>
- linuxPackages_latest_hardened.sch_cake <https://gist.github.com/fa4b407395eeb7d2f4a60059a241a3c1>
- linuxPackages_latest_hardened.tbs <https://gist.github.com/ba54d384c1c645ba43c33a877b7ccddf>

  1 package skipped due to time constraints:

- linuxPackages_latest_hardened.dpdk-kmods

  71 packages built successfully:

- linuxPackages_latest_hardened.acpi_call
- linuxPackages_latest_hardened.akvcam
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
- linuxPackages_latest_hardened.rtl8192eu
- linuxPackages_latest_hardened.rtl8814au
- linuxPackages_latest_hardened.rtl8821au
- linuxPackages_latest_hardened.rtl8821ce
- linuxPackages_latest_hardened.rtl8821cu
- linuxPackages_latest_hardened.rtl88x2bu
- linuxPackages_latest_hardened.rtl88xxau-aircrack
- linuxPackages_latest_hardened.rtw88 (linuxPackages_latest_hardened.rtlwifi_new)
- linuxPackages_latest_hardened.rtw89
- linuxPackages_latest_hardened.sysdig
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
- linuxPackages_latest_hardened.vendor-reset
- linuxPackages_latest_hardened.vhba
- linuxPackages_latest_hardened.virtualbox
- linuxPackages_latest_hardened.virtualboxGuestAdditions
- linuxPackages_latest_hardened.x86_energy_perf_policy
- linuxPackages_latest_hardened.xpadneo
- linuxPackages_latest_hardened.zenpower
- linuxPackages_latest_hardened.zfs (linuxPackages_latest_hardened.zfsStable)
- linuxPackages_latest_hardened.zfsUnstable

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
