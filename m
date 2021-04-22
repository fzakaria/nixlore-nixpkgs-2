From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod: 5.11.15 -> 5.11.16
Date: Thu, 22 Apr 2021 07:57:41 +0000
Message-ID: <120167.c824627854@nixpkgs.nixlore.dev>
In-Reply-To: <120167@nixpkgs.nixlore.dev>
References: <120167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120167#issuecomment-824627854
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120167` at 1dfdf076 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  47 packages marked as broken and skipped:

- linuxPackages_xanmod.acpi_call
- linuxPackages_xanmod.akvcam
- linuxPackages_xanmod.anbox
- linuxPackages_xanmod.batman_adv
- linuxPackages_xanmod.bcc
- linuxPackages_xanmod.can-isotp
- linuxPackages_xanmod.cryptodev
- linuxPackages_xanmod.ddcci-driver
- linuxPackages_xanmod.digimend
- linuxPackages_xanmod.dpdk
- ...

  1 package failed to build:

- linuxPackages_xanmod.perf <https://gist.github.com/e0b3374e560cc800ae432342f44676f9>

  4 packages built successfully:

- linuxPackages_xanmod.cpupower
- linuxPackages_xanmod.hyperv-daemons
- linuxPackages_xanmod.tmon
- linuxPackages_xanmod.usbip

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

--------

Result of `nixpkgs-review pr 120167` at 1dfdf076 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- linuxPackages_xanmod.ixgbevf
- linuxPackages_xanmod.lttng-modules
- linuxPackages_xanmod.ndiswrapper
- linuxPackages_xanmod.nvidia_x11_legacy304
- linuxPackages_xanmod.phc-intel
- linuxPackages_xanmod.r8125
- linuxPackages_xanmod.rtl8723bs
- linuxPackages_xanmod.sch_cake
- linuxPackages_xanmod.tbs

  19 packages failed to build:

- linuxPackages_xanmod.amdgpu-pro <https://gist.github.com/1814877e864234094a8bb3ea45f7faba>
- linuxPackages_xanmod.anbox <https://gist.github.com/b95f3b58d293047e06a0d53a30cbf053>
- linuxPackages_xanmod.cryptodev <https://gist.github.com/e54ba14dfc552418ca17c383da1916a2>
- linuxPackages_xanmod.ena <https://gist.github.com/af6fe06c2d4719b573ab4198daf9521c>
- linuxPackages_xanmod.evdi <https://gist.github.com/a93478ea9cfe557d66dbdbbf24c468a0>
- linuxPackages_xanmod.mbp2018-bridge-drv <https://gist.github.com/9e8c5897d24e3dbb44e22e09b7686433>
- linuxPackages_xanmod.mwprocapture <https://gist.github.com/ddac130bececb5df8437881a64cd0011>
- linuxPackages_xanmod.mxu11x0 <https://gist.github.com/60afe48fc36a1d04fe0b582b523bfb55>
- linuxPackages_xanmod.nvidia_x11_beta <https://gist.github.com/aba621b60c7eaa72a0501b63ccfeae6b>
- linuxPackages_xanmod.nvidia_x11_legacy340 <https://gist.github.com/51230109adc2a6d9e6e77f2018464f44>
- linuxPackages_xanmod.nvidia_x11_legacy390 <https://gist.github.com/c939cd08a577e9994be2d737f4968535>
- linuxPackages_xanmod.nvidia_x11_vulkan_beta <https://gist.github.com/ac769c67ce5838cf60bf20082c6b65c6>
- linuxPackages_xanmod.perf <https://gist.github.com/feef86903957ca988a55dd7ea906e31b>
- linuxPackages_xanmod.rtl8192eu <https://gist.github.com/0a5706d69264d5d70f6c44348c71d663>
- linuxPackages_xanmod.rtl8812au <https://gist.github.com/21b2141116b2e7179477b6dcd7b4586c>
- linuxPackages_xanmod.rtl8814au <https://gist.github.com/6d6e8bf0b37d61fab83c222d34d79578>
- linuxPackages_xanmod.rtl8821au <https://gist.github.com/65b3049e4fa6e32dabcb0ecb0e910190>
- linuxPackages_xanmod.rtl88xxau-aircrack <https://gist.github.com/0f101b28944ea2dd81fb56f80dd7ac41>
- linuxPackages_xanmod.virtualboxGuestAdditions <https://gist.github.com/e673b4aa8c446f5a8f39712a6dc1001c>

  3 packages skipped due to time constraints:

- linuxPackages_xanmod.dpdk
- linuxPackages_xanmod.openafs (linuxPackages_xanmod.openafs_1_8)
- linuxPackages_xanmod.openafs_1_9

  54 packages built successfully:

- linuxPackages_xanmod.acpi_call
- linuxPackages_xanmod.akvcam
- linuxPackages_xanmod.asus-wmi-sensors
- linuxPackages_xanmod.batman_adv
- linuxPackages_xanmod.bbswitch
- linuxPackages_xanmod.bcc
- linuxPackages_xanmod.bpftrace
- linuxPackages_xanmod.broadcom_sta
- linuxPackages_xanmod.can-isotp
- linuxPackages_xanmod.chipsec
- linuxPackages_xanmod.cpupower
- linuxPackages_xanmod.ddcci-driver
- linuxPackages_xanmod.digimend
- linuxPackages_xanmod.facetimehd
- linuxPackages_xanmod.fwts-efi-runtime
- linuxPackages_xanmod.gcadapter-oc-kmod
- linuxPackages_xanmod.hyperv-daemons
- linuxPackages_xanmod.intel-speed-select
- linuxPackages_xanmod.isgx
- linuxPackages_xanmod.it87
- linuxPackages_xanmod.jool
- linux_xanmod (linuxPackages_xanmod.kernel)
- linuxPackages_xanmod.mba6x_bl
- linuxPackages_xanmod.netatop
- linuxPackages_xanmod.nvidia_x11
- linuxPackages_xanmod.nvidiabl
- linuxPackages_xanmod.oci-seccomp-bpf-hook
- linuxPackages_xanmod.openrazer
- linuxPackages_xanmod.ply
- linuxPackages_xanmod.r8168
- linuxPackages_xanmod.rtl8821ce
- linuxPackages_xanmod.rtl8821cu
- linuxPackages_xanmod.rtl88x2bu
- linuxPackages_xanmod.rtw88 (linuxPackages_xanmod.rtlwifi_new)
- linuxPackages_xanmod.sysdig
- linuxPackages_xanmod.system76
- linuxPackages_xanmod.system76-acpi
- linuxPackages_xanmod.system76-io
- linuxPackages_xanmod.systemtap
- linuxPackages_xanmod.tmon
- linuxPackages_xanmod.tp_smapi
- linuxPackages_xanmod.turbostat
- linuxPackages_xanmod.tuxedo-keyboard
- linuxPackages_xanmod.usbip
- linuxPackages_xanmod.v4l2loopback
- linuxPackages_xanmod.v86d
- linuxPackages_xanmod.vendor-reset
- linuxPackages_xanmod.vhba
- linuxPackages_xanmod.virtualbox
- linuxPackages_xanmod.x86_energy_perf_policy
- linuxPackages_xanmod.xpadneo
- linuxPackages_xanmod.zenpower
- linuxPackages_xanmod.zfs (linuxPackages_xanmod.zfsStable)
- linuxPackages_xanmod.zfsUnstable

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
