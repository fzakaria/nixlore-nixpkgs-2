From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [20.09] Kernel backports
Date: Sat, 05 Jun 2021 22:10:36 +0000
Message-ID: <125840.c855302583@nixpkgs.nixlore.dev>
In-Reply-To: <125840@nixpkgs.nixlore.dev>
References: <125840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125840#issuecomment-855302583
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125840` at 83ad31d8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  17 packages failed to build:

- crosvm <https://gist.github.com/d68ba617a3260a8e916c55b543113684>
- linuxPackages.amdgpu-pro <https://gist.github.com/f6ee0d23f400155561f63731c328e9ae> (linuxPackages_5_4.amdgpu-pro)
- linuxPackages.cryptodev <https://gist.github.com/ba559fdd4411828890f10d86220db350> (linuxPackages_5_4.cryptodev)
- linuxPackages.ixgbevf <https://gist.github.com/1f4fa0450bd6f085c3547306b6167241> (linuxPackages_5_4.ixgbevf)
- linuxPackages.lttng-modules <https://gist.github.com/4b3925f6cd08d5ee458c6f36d32cdbfc> (linuxPackages_5_4.lttng-modules)
- linuxPackages.mxu11x0 <https://gist.github.com/f1100717c2427a08fe380e108541364e> (linuxPackages_5_4.mxu11x0)
- linuxPackages.ndiswrapper <https://gist.github.com/5bc8a1fb37bc18455069ab03a3310fcb> (linuxPackages_5_4.ndiswrapper)
- linuxPackages.nvidia_x11_legacy304 <https://gist.github.com/f724686ad01b0760e730d23618e78162> (linuxPackages_5_4.nvidia_x11_legacy304)
- linuxPackages.openafs <https://gist.github.com/96ebcf1edd04ee2980e7de44bb6251d3> (linuxPackages_5_4.openafs)
- linuxPackages.phc-intel <https://gist.github.com/26c05e0dd06b04d83496ecf1cb6f3db0> (linuxPackages_5_4.phc-intel)
- linuxPackages.r8168 <https://gist.github.com/3b6cfca05f84d3385ce08fc107f3a1db> (linuxPackages_5_4.r8168)
- linuxPackages.rtl8723bs <https://gist.github.com/20be101abe3b801db39007042b3abe31> (linuxPackages_5_4.rtl8723bs)
- linuxPackages.rtl8814au <https://gist.github.com/d8f457be6e35a3339c97549bdd709d37> (linuxPackages_5_4.rtl8814au)
- linuxPackages.rtl8821au <https://gist.github.com/5576b4368ba915f5b092a0afd0f1e9a6> (linuxPackages_5_4.rtl8821au)
- linuxPackages.rtlwifi_new <https://gist.github.com/104fb2307c20bf5ef03a1ff5aaa15938> (linuxPackages_5_4.rtlwifi_new)
- linuxPackages.sch_cake <https://gist.github.com/b9eecf623b78c137bee70bb83e037893> (linuxPackages_5_4.sch_cake)
- linuxPackages.tbs <https://gist.github.com/9e4c9816add5935b15ff0c6680386639> (linuxPackages_5_4.tbs)

  1070 packages skipped due to time constraints:

- bpftool
- cargo-flamegraph
- cryptodev (linuxPackages_4_9.cryptodev)
- displaylink
- freefall
- gnome3.gnome-applets
- gpio-utils
- linux-libre (linuxPackages-libre.kernel)
- linuxPackages-libre.acpi_call
- linuxPackages-libre.amdgpu-pro
- ...

  53 packages built successfully:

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
- linuxPackages.openrazer (linuxPackages_5_4.openrazer)
- linuxPackages.r8125 (linuxPackages_5_4.r8125)
- linuxPackages.rtl8192eu (linuxPackages_5_4.rtl8192eu)
- linuxPackages.rtl8812au (linuxPackages_5_4.rtl8812au)
- linuxPackages.rtl8821ce (linuxPackages_5_4.rtl8821ce)
- linuxPackages.rtl8821cu (linuxPackages_5_4.rtl8821cu)
- linuxPackages.rtl88x2bu (linuxPackages_5_4.rtl88x2bu)
- linuxPackages.rtl88xxau-aircrack (linuxPackages_5_4.rtl88xxau-aircrack)
- linuxPackages.sysdig (linuxPackages_5_4.sysdig)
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

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
