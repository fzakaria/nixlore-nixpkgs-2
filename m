From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [20.09] Kernels 2021-05-09
Date: Wed, 12 May 2021 00:30:49 +0000
Message-ID: <122630.c839333830@nixpkgs.nixlore.dev>
In-Reply-To: <122630@nixpkgs.nixlore.dev>
References: <122630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122630#issuecomment-839333830
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122630` at c845af6c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  374 packages marked as broken and skipped:

- cryptodev
- linuxPackages-libre.amdgpu-pro
- linuxPackages-libre.cryptodev
- linuxPackages-libre.ixgbevf
- linuxPackages-libre.lttng-modules
- linuxPackages-libre.mxu11x0
- linuxPackages-libre.ndiswrapper
- linuxPackages-libre.nvidia_x11_legacy304
- linuxPackages-libre.openafs
- linuxPackages-libre.phc-intel
- ...

  1 package failed to build:

- crosvm <https://gist.github.com/7188d747fb6aeef33c800ce74c7beb51>

  757 packages skipped due to time constraints:

- bpftool
- cargo-flamegraph
- displaylink
- freefall
- gnome3.gnome-applets
- gpio-utils
- linux-libre (linuxPackages-libre.kernel)
- linuxPackages-libre.acpi_call
- linuxPackages-libre.anbox
- linuxPackages-libre.asus-wmi-sensors
- ...

  54 packages built successfully:

- bumblebee
- geekbench
- linux (linuxPackages.kernel ,linuxPackages_5_4.kernel ,linux_5_4)
- linuxPackages.acpi_call (linuxPackages_5_4.acpi_call)
- linuxPackages.anbox (linuxPackages_5_4.anbox)
- linuxPackages.asus-wmi-sensors (linuxPackages_5_4.asus-wmi-sensors)
- linuxPackages.batman_adv (linuxPackages_5_4.batman_adv)
- linuxPackages.bbswitch (linuxPackages_5_4.bbswitch)
- linuxPackages.bcc (linuxPackages_5_4.bcc)
- linuxPackages.bpftrace (linuxPackages_5_4.bpftrace)
- linuxPackages.broadcom_sta (linuxPackages_5_4.broadcom_sta)
- linuxPackages.can-isotp (linuxPackages_5_4.can-isotp)
- linuxPackages.chipsec (linuxPackages_5_4.chipsec)
- linuxPackages.ddcci-driver (linuxPackages_5_4.ddcci-driver)
- linuxPackages.digimend (linuxPackages_5_4.digimend)
- linuxPackages.ena (linuxPackages_5_4.ena)
- linuxPackages.evdi (linuxPackages_5_4.evdi)
- linuxPackages.exfat-nofuse (linuxPackages_5_4.exfat-nofuse)
- linuxPackages.facetimehd (linuxPackages_5_4.facetimehd)
- linuxPackages.fwts-efi-runtime (linuxPackages_5_4.fwts-efi-runtime)
- linuxPackages.it87 (linuxPackages_5_4.it87)
- linuxPackages.jool (linuxPackages_5_4.jool)
- linuxPackages.mba6x_bl (linuxPackages_5_4.mba6x_bl)
- linuxPackages.mwprocapture (linuxPackages_5_4.mwprocapture)
- linuxPackages.netatop (linuxPackages_5_4.netatop)
- linuxPackages.nvidia_x11 (linuxPackages.nvidia_x11_beta ,linuxPackages_5_4.nvidia_x11 ,linuxPackages_5_4.nvidia_x11_beta)
- linuxPackages.nvidia_x11_legacy340 (linuxPackages_5_4.nvidia_x11_legacy340)
- linuxPackages.nvidia_x11_legacy390 (linuxPackages_5_4.nvidia_x11_legacy390)
- linuxPackages.nvidiabl (linuxPackages_5_4.nvidiabl)
- linuxPackages.oci-seccomp-bpf-hook (linuxPackages_5_4.oci-seccomp-bpf-hook)
- linuxPackages.openafs_1_8 (linuxPackages_5_4.openafs_1_8)
- linuxPackages.openrazer (linuxPackages_5_4.openrazer)
- linuxPackages.r8125 (linuxPackages_5_4.r8125)
- linuxPackages.rtl8192eu (linuxPackages_5_4.rtl8192eu)
- linuxPackages.rtl8812au (linuxPackages_5_4.rtl8812au)
- linuxPackages.rtl8821ce (linuxPackages_5_4.rtl8821ce)
- linuxPackages.rtl8821cu (linuxPackages_5_4.rtl8821cu)
- linuxPackages.rtl88x2bu (linuxPackages_5_4.rtl88x2bu)
- linuxPackages.rtl88xxau-aircrack (linuxPackages_5_4.rtl88xxau-aircrack)
- linuxPackages.system76 (linuxPackages_5_4.system76)
- linuxPackages.system76-acpi (linuxPackages_5_4.system76-acpi)
- linuxPackages.system76-io (linuxPackages_5_4.system76-io)
- linuxPackages.systemtap (linuxPackages_5_4.systemtap)
- linuxPackages.tp_smapi (linuxPackages_5_4.tp_smapi)
- linuxPackages.tuxedo-keyboard (linuxPackages_5_4.tuxedo-keyboard)
- linuxPackages.v4l2loopback (linuxPackages_5_4.v4l2loopback)
- linuxPackages.v86d (linuxPackages_5_4.v86d)
- linuxPackages.vhba (linuxPackages_5_4.vhba)
- linuxPackages.virtualbox (linuxPackages_5_4.virtualbox)
- linuxPackages.virtualboxGuestAdditions (linuxPackages_5_4.virtualboxGuestAdditions)
- linuxPackages.wireguard (linuxPackages_5_4.wireguard)
- linuxPackages.xpadneo (linuxPackages_5_4.xpadneo)
- linuxPackages.zenpower (linuxPackages_5_4.zenpower)
- linuxPackages.zfs (linuxPackages.zfsStable ,linuxPackages.zfsUnstable ,linuxPackages_5_4.zfs ,linuxPackages_5_4.zfsStable ,linuxPackages_5_4.zfsUnstable)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
