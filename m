From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] linux_xanmod: 5.12.5 -> 5.12.12
Date: Tue, 22 Jun 2021 14:28:52 +0000
Message-ID: <127789.c866033469@nixpkgs.nixlore.dev>
In-Reply-To: <127789@nixpkgs.nixlore.dev>
References: <127789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127789#issuecomment-866033469
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127789` at 6fb054dd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  44 packages failed to build:

- linuxPackages_xanmod.acpi_call <https://gist.github.com/7b00e68102c302c3dc737725c2e09e99>
- linuxPackages_xanmod.akvcam <https://gist.github.com/f38884fd4daf8b78b83cd400a546fe3b>
- linuxPackages_xanmod.anbox <https://gist.github.com/38d43160f7fe80ebfa132fa409f7d72c>
- linuxPackages_xanmod.batman_adv <https://gist.github.com/e682b4554467229f5030b43712e9be61>
- linuxPackages_xanmod.bcc <https://gist.github.com/e74e3e1fed317750de76cc2f98c155af>
- linuxPackages_xanmod.can-isotp <https://gist.github.com/151e92ae26e61d5cff35b642f872457c>
- linuxPackages_xanmod.cryptodev <https://gist.github.com/7a2627984d4127e1636d6f8cc91d7cf4>
- linuxPackages_xanmod.ddcci-driver <https://gist.github.com/08d53b82d1ceb35fcfb8c17d3780e96e>
- linuxPackages_xanmod.digimend <https://gist.github.com/13cc354de0a72163eca66e33762bb3e5>
- linuxPackages_xanmod.ena <https://gist.github.com/3b91d2da247f52f7017557b57697f2f7>
- linuxPackages_xanmod.evdi <https://gist.github.com/4c1968b28a6195eff1b6ca164068a4f4>
- linuxPackages_xanmod.fwts-efi-runtime <https://gist.github.com/68416da4deb69f0c8dedcfafb315a83e>
- linuxPackages_xanmod.gcadapter-oc-kmod <https://gist.github.com/d592aef785318c6403e036934ce79e3e>
- linuxPackages_xanmod.hid-nintendo <https://gist.github.com/8a9ab6d77797e67048e2e1db0f82cb5e>
- linuxPackages_xanmod.jool <https://gist.github.com/f15d2aae209cdaeb381edf3943587f4f>
- linux_xanmod <https://gist.github.com/c2a3bf7a7c0cd0a84c389f5506d5c6ac> (linuxPackages_xanmod.kernel)
- linuxPackages_xanmod.lttng-modules <https://gist.github.com/319b85f4a330d282b83102bd25f2a2fa>
- linuxPackages_xanmod.mba6x_bl <https://gist.github.com/2715929f4070a6de558e4aa02b8daa47>
- linuxPackages_xanmod.mbp2018-bridge-drv <https://gist.github.com/452587892b48fb8706273600a87fed92>
- linuxPackages_xanmod.mwprocapture <https://gist.github.com/7f60d2ba14852c0b354eff799637f3ee>
- linuxPackages_xanmod.mxu11x0 <https://gist.github.com/66eb12c2d5a99b68b1ad7eb0692bde34>
- linuxPackages_xanmod.netatop <https://gist.github.com/96ea5dd978864f70127ac3d49eec28a6>
- linuxPackages_xanmod.oci-seccomp-bpf-hook <https://gist.github.com/6618380a127e8884d268493c7ae88562>
- linuxPackages_xanmod.openafs <https://gist.github.com/00029cfc3a5d93bf71b50a6662afd927> (linuxPackages_xanmod.openafs_1_8)
- linuxPackages_xanmod.openafs_1_9 <https://gist.github.com/07cd857d0f3220c5349c2e0b3d13435d>
- linuxPackages_xanmod.openrazer <https://gist.github.com/e07c2810a3c53a1b56eabd8eb3063693>
- linuxPackages_xanmod.perf <https://gist.github.com/bcd04333edf91c437909944ddc1947fc>
- linuxPackages_xanmod.r8125 <https://gist.github.com/280bbed14e6c48212fb16234a7f9c71e>
- linuxPackages_xanmod.r8168 <https://gist.github.com/ccc2b6148c33caf2a2542958fb465d09>
- linuxPackages_xanmod.rtl8192eu <https://gist.github.com/d4f730e0a3fe89bff049edc90cd13cb9>
- linuxPackages_xanmod.rtl8723bs <https://gist.github.com/693406074db7a3da0262a2152747c9e3>
- linuxPackages_xanmod.rtl8812au <https://gist.github.com/4e50c83e5b020c26a6d41b1327c08ce6>
- linuxPackages_xanmod.rtl8821ce <https://gist.github.com/52c9c02514ee17281dd11d2e372b2081>
- linuxPackages_xanmod.rtl8821cu <https://gist.github.com/c9fe7604ed148153a27a14747fff4969>
- linuxPackages_xanmod.rtl88x2bu <https://gist.github.com/1232d1f2cb758788ecdfe80ab2234e5b>
- linuxPackages_xanmod.rtw88 <https://gist.github.com/333f6f076ed399f5837b85d5a0b9631b> (linuxPackages_xanmod.rtlwifi_new)
- linuxPackages_xanmod.sch_cake <https://gist.github.com/9cf6a7a591cf79e43aa15ea6b5d81cc8>
- linuxPackages_xanmod.systemtap <https://gist.github.com/805ee14e7edcddcf0cb5c7c9b5099b7c>
- linuxPackages_xanmod.tuxedo-keyboard <https://gist.github.com/457cc35a80a237497a19899162f211e6>
- linuxPackages_xanmod.v4l2loopback <https://gist.github.com/34b63fd73d6f7b425c9a3dd86d141c8c>
- linuxPackages_xanmod.vhba <https://gist.github.com/42bbe51815b5ead445ca32677aa00365>
- linuxPackages_xanmod.xpadneo <https://gist.github.com/06a4fb5c15cebeb74187acd80848921e>
- linuxPackages_xanmod.zfs <https://gist.github.com/2c78ac7ea4d702c75e9fc536ad039323> (linuxPackages_xanmod.zfsStable)
- linuxPackages_xanmod.zfsUnstable <https://gist.github.com/cde5701a5ef6919b30985ad5c8047f8e>

  1 package skipped due to time constraints:

- linuxPackages_xanmod.dpdk

  4 packages built successfully:

- linuxPackages_xanmod.cpupower
- linuxPackages_xanmod.hyperv-daemons
- linuxPackages_xanmod.tmon
- linuxPackages_xanmod.usbip

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
