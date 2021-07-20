From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Linux updates 2021-07-20 (CVE-2021-33909)
Date: Tue, 20 Jul 2021 21:15:29 +0000
Message-ID: <130807.c883713555@nixpkgs.nixlore.dev>
In-Reply-To: <130807@nixpkgs.nixlore.dev>
References: <130807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130807#issuecomment-883713555
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130807` at 55a230a8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  50 packages marked as broken and skipped:

- linuxPackages_testing_bcachefs.acpi_call
- linuxPackages_testing_bcachefs.akvcam
- linuxPackages_testing_bcachefs.anbox
- linuxPackages_testing_bcachefs.apfs
- linuxPackages_testing_bcachefs.batman_adv
- linuxPackages_testing_bcachefs.bcc
- linuxPackages_testing_bcachefs.can-isotp
- linuxPackages_testing_bcachefs.cryptodev
- linuxPackages_testing_bcachefs.ddcci-driver
- linuxPackages_testing_bcachefs.digimend
- linuxPackages_testing_bcachefs.dpdk-kmods
- linuxPackages_testing_bcachefs.ena
- linuxPackages_testing_bcachefs.evdi
- linuxPackages_testing_bcachefs.fwts-efi-runtime
- linuxPackages_testing_bcachefs.gcadapter-oc-kmod
- linuxPackages_testing_bcachefs.hid-nintendo
- linuxPackages_testing_bcachefs.jool
- linuxPackages_testing_bcachefs.lttng-modules
- linuxPackages_testing_bcachefs.mba6x_bl
- linuxPackages_testing_bcachefs.mbp2018-bridge-drv
- linuxPackages_testing_bcachefs.mwprocapture
- linuxPackages_testing_bcachefs.mxu11x0
- linuxPackages_testing_bcachefs.netatop
- linuxPackages_testing_bcachefs.oci-seccomp-bpf-hook
- linuxPackages_testing_bcachefs.openafs
- linuxPackages_testing_bcachefs.openafs_1_8
- linuxPackages_testing_bcachefs.openafs_1_9
- linuxPackages_testing_bcachefs.openrazer
- linuxPackages_testing_bcachefs.r8125
- linuxPackages_testing_bcachefs.r8168
- linuxPackages_testing_bcachefs.rtl8192eu
- linuxPackages_testing_bcachefs.rtl8723bs
- linuxPackages_testing_bcachefs.rtl8812au
- linuxPackages_testing_bcachefs.rtl8821ce
- linuxPackages_testing_bcachefs.rtl8821cu
- linuxPackages_testing_bcachefs.rtl88x2bu
- linuxPackages_testing_bcachefs.rtlwifi_new
- linuxPackages_testing_bcachefs.rtw88
- linuxPackages_testing_bcachefs.rtw89
- linuxPackages_testing_bcachefs.sch_cake
- linuxPackages_testing_bcachefs.systemtap
- linuxPackages_testing_bcachefs.tuxedo-keyboard
- linuxPackages_testing_bcachefs.v4l2loopback
- linuxPackages_testing_bcachefs.veikk-linux-driver
- linuxPackages_testing_bcachefs.vhba
- linuxPackages_testing_bcachefs.xmm7360-pci
- linuxPackages_testing_bcachefs.xpadneo
- linuxPackages_testing_bcachefs.zfs
- linuxPackages_testing_bcachefs.zfsStable
- linuxPackages_testing_bcachefs.zfsUnstable

  23 packages failed to build:

- linux_4_4 <https://gist.github.com/0386c67072ed254cfb8362af32f4eb27> (linuxPackages_4_4.kernel)
- linuxPackages_4_4.mbp2018-bridge-drv <https://gist.github.com/fd2c0ced273daeb6833db6239b949a42>
- linuxPackages_4_4.mwprocapture <https://gist.github.com/4a4b1de6985c8f90ccb87654dc713e1d>
- linuxPackages_4_4.systemtap <https://gist.github.com/d385f52492d2752f36c51cc208386221>
- linuxPackages_4_4.veikk-linux-driver <https://gist.github.com/88f617a7e5ae2943dcd2aa7c86a0c36e>
- linuxPackages_4_4.xmm7360-pci <https://gist.github.com/8eefa8628e53d03511d9f21c4cc062f5>
- linux_4_9 <https://gist.github.com/d07c760a61099fb1cfd54da1cdcbe4df> (linuxPackages_4_9.kernel)
- linuxPackages_4_9.mbp2018-bridge-drv <https://gist.github.com/a3d19474db2a1029da29ca6bf2b45a98>
- linuxPackages_4_9.mwprocapture <https://gist.github.com/3c1d6b3959b68415e25ff75893f84616>
- linuxPackages_4_9.systemtap <https://gist.github.com/ff72b7065ef1916f0d444271f6430b88>
- linuxPackages_4_9.veikk-linux-driver <https://gist.github.com/5c7ca50a80596136867159425f71964f>
- linuxPackages_4_9.xmm7360-pci <https://gist.github.com/7054a338033ab62a19c31f46573d794e>
- linuxPackages_5_4.mwprocapture <https://gist.github.com/f2c3a3f12c763d490647b5a2d41fba4d>
- linuxPackages_5_4.mxu11x0 <https://gist.github.com/66d514adaa82ceb635a6268825ec4269>
- linux_latest_hardened <https://gist.github.com/f50faa042b18117f0e32c0638ea60bdb> (linuxPackages_latest_hardened.kernel)
- linuxPackages_latest_hardened.mbp2018-bridge-drv <https://gist.github.com/0990a5d9ce770b542623522ff6821a4c>
- linuxPackages_latest_hardened.mwprocapture <https://gist.github.com/0b8c391f6ed8a97bc720f88b9475c469>
- linuxPackages_latest_hardened.mxu11x0 <https://gist.github.com/6180de9ed6e8a22b62adfa574c8e0e83>
- linuxPackages_latest_hardened.openafs <https://gist.github.com/4e2c1b71718095e51c4db14c4a6f022a> (linuxPackages_latest_hardened.openafs_1_8)
- linuxPackages_latest_hardened.openafs_1_9 <https://gist.github.com/3b8837038942051cba2cdcbee506a51a>
- linuxPackages_latest_hardened.systemtap <https://gist.github.com/3d37e627f77f376d5e7701aa0f1b8f83>
- linuxPackages_latest_hardened.veikk-linux-driver <https://gist.github.com/524d05bf7010655f6a493ea23fce6bfb>
- linuxPackages_latest_hardened.xmm7360-pci <https://gist.github.com/eaf19656845a6c6bac690543095eae8a>

  601 packages skipped due to time constraints:

- bpftools
- cargo-flamegraph
- crosvm
- cryptodev (linuxPackages_4_9.cryptodev)
- freefall
- gnome.gnome-applets
- gpio-utils
- linux (linuxPackages.kernel ,linuxPackages_5_10.kernel ,linux_5_10)
- linux-libre (linuxPackages-libre.kernel)
- linuxPackages-libre.acpi_call
- ...

  5 packages built successfully:

- linux_5_4 (linuxPackages_5_4.kernel)
- linuxPackages_5_4.mbp2018-bridge-drv
- linuxPackages_5_4.systemtap
- linuxPackages_5_4.veikk-linux-driver
- linuxPackages_5_4.xmm7360-pci

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
