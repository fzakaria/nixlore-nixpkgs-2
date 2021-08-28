From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod: 5.13.12 -> 5.13.13
Date: Sat, 28 Aug 2021 04:30:06 +0000
Message-ID: <135997.c907565934@nixpkgs.nixlore.dev>
In-Reply-To: <135997@nixpkgs.nixlore.dev>
References: <135997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135997#issuecomment-907565934
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135997` at 9bd880fa run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  23 packages failed to build:

- linuxPackages_xanmod.acpi_call <https://gist.github.com/35d8b52e11c685fb299529ff16a370f8>
- linuxPackages_xanmod.anbox <https://gist.github.com/535c671b9752269866e2288348a49648>
- linuxPackages_xanmod.can-isotp <https://gist.github.com/a384ef9ae9cb3d596494d21ca91f3047>
- linuxPackages_xanmod.cryptodev <https://gist.github.com/103c52a82ebc32b4890e330ab111aa87>
- linuxPackages_xanmod.ddcci-driver <https://gist.github.com/b4dd1a94c9558858fbe3f182f99ecf70>
- linuxPackages_xanmod.digimend <https://gist.github.com/1ce2d34ee016bc68cb28e476a3af6087>
- linuxPackages_xanmod.fwts-efi-runtime <https://gist.github.com/818a1bc0d3b8a876af982f3afcd7658e>
- linuxPackages_xanmod.gcadapter-oc-kmod <https://gist.github.com/4b2a21565ecc74758042d9e30e7b6310>
- linuxPackages_xanmod.hid-nintendo <https://gist.github.com/00e430a98fffb1729a946bad11634661>
- linux_xanmod <https://gist.github.com/70659c8bfdd1f43263581e0919b8e3d7> (linuxPackages_xanmod.kernel)
- linuxPackages_xanmod.mba6x_bl <https://gist.github.com/b64e4790a9b55ca6e08ecefb240ffd24>
- linuxPackages_xanmod.mbp2018-bridge-drv <https://gist.github.com/520850ff24b642e15297a5fc5b134fe9>
- linuxPackages_xanmod.mwprocapture <https://gist.github.com/42c743c874d7bdb6b43a19b19a0de915>
- linuxPackages_xanmod.mxu11x0 <https://gist.github.com/b5c9447107d93723380281f4d3e46e7a>
- linuxPackages_xanmod.netatop <https://gist.github.com/a22b3dad14788ca08c65b48240d28678>
- linuxPackages_xanmod.r8125 <https://gist.github.com/a2708bc6cf277825a168b67c6a919360>
- linuxPackages_xanmod.r8168 <https://gist.github.com/1e924237d4d3949a9d4f0f876d4edb3f>
- linuxPackages_xanmod.sch_cake <https://gist.github.com/4af8beaf81dbbde6f139dc59fd6ea6e3>
- linuxPackages_xanmod.tuxedo-keyboard <https://gist.github.com/00a26fa0e9053bbc2a3716528f1f4d66>
- linuxPackages_xanmod.v4l2loopback <https://gist.github.com/23180df1621d18d488ecf179ddefd5ee>
- linuxPackages_xanmod.veikk-linux-driver <https://gist.github.com/abaef6234cf06bc3764006b18e1a90a4>
- linuxPackages_xanmod.vhba <https://gist.github.com/bf7307bc65cff41207ee2e158758fc4b>
- linuxPackages_xanmod.xmm7360-pci <https://gist.github.com/f382caf4e58100a7f588e11c84f60832>

  27 packages skipped due to time constraints:

- linuxPackages_xanmod.akvcam
- linuxPackages_xanmod.apfs
- linuxPackages_xanmod.batman_adv
- linuxPackages_xanmod.bcc
- linuxPackages_xanmod.dpdk-kmods
- linuxPackages_xanmod.ena
- linuxPackages_xanmod.evdi
- linuxPackages_xanmod.hyperv-daemons
- linuxPackages_xanmod.jool
- linuxPackages_xanmod.lttng-modules
- ...

  2 packages built successfully:

- linuxPackages_xanmod.cpupower
- linuxPackages_xanmod.tmon

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 135997` at 9bd880fa run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages failed to build:

- linuxPackages_xanmod.amdgpu-pro <https://gist.github.com/5aa54015560be5d8ae67fc53195badc5>
- linuxPackages_xanmod.anbox <https://gist.github.com/eeb2b0c9c4952c0d2a6d77a7d0b24a3d>
- linuxPackages_xanmod.ixgbevf <https://gist.github.com/8ec4fd057ee89724a85a13bfdd0bac30>
- linuxPackages_xanmod.mxu11x0 <https://gist.github.com/96949049d011b393c0265694ceacaa29>
- linuxPackages_xanmod.ndiswrapper <https://gist.github.com/2ec782e8038052ef3fcc06a05f76f185>
- linuxPackages_xanmod.nvidia_x11_legacy340 <https://gist.github.com/28c2b9ea0a8cb2f6477840f77c43bd4d>
- linuxPackages_xanmod.nvidia_x11_legacy390 <https://gist.github.com/36fd3b9339cfe934f9514b400165d84f>
- linuxPackages_xanmod.nvidia_x11_vulkan_beta <https://gist.github.com/056706598b4a6ad268b5d2138702ad84>
- linuxPackages_xanmod.perf <https://gist.github.com/5e9aa781a5cedb3c7882acf9b64b9ecd>
- linuxPackages_xanmod.phc-intel <https://gist.github.com/4c854aadbde78e534467d2d4edcb7de5>
- linuxPackages_xanmod.rtl8723bs <https://gist.github.com/0e89a7bebe7324f383e0097518f26f39>
- linuxPackages_xanmod.sch_cake <https://gist.github.com/c225327038fe7fdf122ed82852610ee6>
- linuxPackages_xanmod.tbs <https://gist.github.com/52f1744ccd8d0cc4068bf9fb20a38389>

  5 packages skipped due to time constraints:

- linuxPackages_xanmod.dpdk-kmods
- linuxPackages_xanmod.openafs (linuxPackages_xanmod.openafs_1_8)
- linuxPackages_xanmod.openafs_1_9
- linuxPackages_xanmod.sysdig
- linuxPackages_xanmod.zfs (linuxPackages_xanmod.zfsStable ,linuxPackages_xanmod.zfsUnstable)

  72 packages built successfully:

- linuxPackages_xanmod.acpi_call
- linuxPackages_xanmod.akvcam
- linuxPackages_xanmod.apfs
- linuxPackages_xanmod.asus-wmi-sensors
- linuxPackages_xanmod.batman_adv
- linuxPackages_xanmod.bbswitch
- linuxPackages_xanmod.bcc
- linuxPackages_xanmod.bpftrace
- linuxPackages_xanmod.broadcom_sta
- linuxPackages_xanmod.can-isotp
- linuxPackages_xanmod.chipsec
- linuxPackages_xanmod.cpupower
- linuxPackages_xanmod.cryptodev
- linuxPackages_xanmod.ddcci-driver
- linuxPackages_xanmod.digimend
- linuxPackages_xanmod.ena
- linuxPackages_xanmod.evdi
- linuxPackages_xanmod.facetimehd
- linuxPackages_xanmod.fwts-efi-runtime
- linuxPackages_xanmod.gcadapter-oc-kmod
- linuxPackages_xanmod.hid-nintendo
- linuxPackages_xanmod.hyperv-daemons
- linuxPackages_xanmod.intel-speed-select
- linuxPackages_xanmod.isgx
- linuxPackages_xanmod.it87
- linuxPackages_xanmod.jool
- linux_xanmod (linuxPackages_xanmod.kernel)
- linuxPackages_xanmod.kvmfr
- linuxPackages_xanmod.lttng-modules
- linuxPackages_xanmod.mba6x_bl
- linuxPackages_xanmod.mbp2018-bridge-drv
- linuxPackages_xanmod.mwprocapture
- linuxPackages_xanmod.netatop
- linuxPackages_xanmod.nvidia_x11
- linuxPackages_xanmod.nvidia_x11_beta
- linuxPackages_xanmod.nvidiabl
- linuxPackages_xanmod.oci-seccomp-bpf-hook
- linuxPackages_xanmod.openrazer
- linuxPackages_xanmod.ply
- linuxPackages_xanmod.r8125
- linuxPackages_xanmod.r8168
- linuxPackages_xanmod.rtl8188eus-aircrack
- linuxPackages_xanmod.rtl8192eu
- linuxPackages_xanmod.rtl8812au
- linuxPackages_xanmod.rtl8814au
- linuxPackages_xanmod.rtl8821au
- linuxPackages_xanmod.rtl8821ce
- linuxPackages_xanmod.rtl8821cu
- linuxPackages_xanmod.rtl88x2bu
- linuxPackages_xanmod.rtl88xxau-aircrack
- linuxPackages_xanmod.rtw88 (linuxPackages_xanmod.rtlwifi_new)
- linuxPackages_xanmod.rtw89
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
- linuxPackages_xanmod.veikk-linux-driver
- linuxPackages_xanmod.vendor-reset
- linuxPackages_xanmod.vhba
- linuxPackages_xanmod.virtualbox
- linuxPackages_xanmod.virtualboxGuestAdditions
- linuxPackages_xanmod.x86_energy_perf_policy
- linuxPackages_xanmod.xmm7360-pci
- linuxPackages_xanmod.xpadneo
- linuxPackages_xanmod.zenpower

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
