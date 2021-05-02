From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_lqx: 5.11.16 -> 5.11.18
Date: Sun, 02 May 2021 14:06:22 +0000
Message-ID: <121498.c830815049@nixpkgs.nixlore.dev>
In-Reply-To: <121498@nixpkgs.nixlore.dev>
References: <121498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121498#issuecomment-830815049
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121498` at 6eb867b9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

  14 packages failed to build:

- linuxPackages_lqx.amdgpu-pro <https://gist.github.com/add2a04a3bb8b9b0730119accd3c1205>
- linuxPackages_lqx.anbox <https://gist.github.com/5f84b9679540c7848d11774bbcb2931e>
- linuxPackages_lqx.cryptodev <https://gist.github.com/75885f21fd9024a30f38bdf38c798504>
- linuxPackages_lqx.ena <https://gist.github.com/14216036fafe38e1f2bef0d88b59ddc0>
- linuxPackages_lqx.mbp2018-bridge-drv <https://gist.github.com/5346fd92bd14b673e5616794499c77cd>
- linuxPackages_lqx.mwprocapture <https://gist.github.com/db2c95d0c7a2e9b0536fc2d2bc522f7e>
- linuxPackages_lqx.mxu11x0 <https://gist.github.com/4634ad59e9dd5aa7439456a24b50a099>
- linuxPackages_lqx.nvidia_x11_legacy340 <https://gist.github.com/6917c8d766b7b41f93698fc7ee867cd4>
- linuxPackages_lqx.nvidia_x11_vulkan_beta <https://gist.github.com/00155e696dcbd7dea13b04b0a8e523fa>
- linuxPackages_lqx.rtl8192eu <https://gist.github.com/5d1ce3fa8620eba5d0f1993baae53774>
- linuxPackages_lqx.rtl8812au <https://gist.github.com/0019cb20a0d30f0a520e4d75922893fa>
- linuxPackages_lqx.rtl8814au <https://gist.github.com/281dca49194e770a1ddeda26ee2abb51>
- linuxPackages_lqx.rtl8821au <https://gist.github.com/873308f29d8e83549f247f21ab5ebddb>
- linuxPackages_lqx.virtualboxGuestAdditions <https://gist.github.com/9a91dac3f422c3bbffa91a04c8d0338c>

  4 packages skipped due to time constraints:

- linuxPackages_lqx.dpdk
- linuxPackages_lqx.openafs (linuxPackages_lqx.openafs_1_8)
- linuxPackages_lqx.openafs_1_9
- linuxPackages_lqx.rtl88x2bu

  58 packages built successfully:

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
- linuxPackages_lqx.rtl8821ce
- linuxPackages_lqx.rtl8821cu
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

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/kernel/manual-config.nix:288:9:
```
    |
288 |         license = lib.licenses.gpl2;
    |         ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
