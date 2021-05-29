From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod: 5.12.7 -> 5.12.8
Date: Sat, 29 May 2021 03:39:15 +0000
Message-ID: <124840.c850762384@nixpkgs.nixlore.dev>
In-Reply-To: <124840@nixpkgs.nixlore.dev>
References: <124840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124840#issuecomment-850762384
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124840` at f861cd33 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  44 packages failed to build:

- linuxPackages_xanmod.acpi_call <https://gist.github.com/fbbb8493f409c319a274e21f65d707b5>
- linuxPackages_xanmod.akvcam <https://gist.github.com/a8595f296ca7c361a252db15129a472a>
- linuxPackages_xanmod.anbox <https://gist.github.com/410d4c1f152cdbc0715d323d5327cafc>
- linuxPackages_xanmod.batman_adv <https://gist.github.com/292d37c4e28b6c78b8d47f5b2bb82a5b>
- linuxPackages_xanmod.bcc <https://gist.github.com/30dffa5f428b7f7db07e940712efa5da>
- linuxPackages_xanmod.can-isotp <https://gist.github.com/7e12ee25c8428769ac3aa159d01e70fe>
- linuxPackages_xanmod.cryptodev <https://gist.github.com/a2336eecf2bdeebb7f4dd18ecd729e80>
- linuxPackages_xanmod.ddcci-driver <https://gist.github.com/7a5ea8cc3fb8cbbab1b7fabc552a3c30>
- linuxPackages_xanmod.digimend <https://gist.github.com/198ba691c91b8dc6c7bd4304cb9e1258>
- linuxPackages_xanmod.ena <https://gist.github.com/0abf0017c54792e6257524a1d27f417f>
- linuxPackages_xanmod.evdi <https://gist.github.com/9bf3f4eb5e4fc4d40418295eb4742151>
- linuxPackages_xanmod.fwts-efi-runtime <https://gist.github.com/fef6c5b54ebe2322bf4e34827f45ef36>
- linuxPackages_xanmod.gcadapter-oc-kmod <https://gist.github.com/7ee8ad0162455ad5c42d412dedcd29f8>
- linuxPackages_xanmod.hid-nintendo <https://gist.github.com/cd8905813aba80ccfbc223cf845f4109>
- linuxPackages_xanmod.jool <https://gist.github.com/83072785ea9aeb7409c60ed96e078768>
- linux_xanmod <https://gist.github.com/5884a6b2de7f831214a70829a1115af3> (linuxPackages_xanmod.kernel)
- linuxPackages_xanmod.lttng-modules <https://gist.github.com/9fd533aa263548ae0fce685069e1c75b>
- linuxPackages_xanmod.mba6x_bl <https://gist.github.com/f7e151520f8a664c39cd61dc99b54615>
- linuxPackages_xanmod.mbp2018-bridge-drv <https://gist.github.com/75a8ce657ac293af12c4933b18042bc3>
- linuxPackages_xanmod.mwprocapture <https://gist.github.com/197e57f5e8746044daa0028d19d0f294>
- linuxPackages_xanmod.mxu11x0 <https://gist.github.com/138de0a7b4d46f16f2c7289291f98635>
- linuxPackages_xanmod.netatop <https://gist.github.com/076fae7ce7840d4d914787f1ad37ce04>
- linuxPackages_xanmod.oci-seccomp-bpf-hook <https://gist.github.com/998087d77ba1b412611d673d6d7feb5a>
- linuxPackages_xanmod.openafs <https://gist.github.com/48ec234833b40d9f4d397d7ada76e21e> (linuxPackages_xanmod.openafs_1_8)
- linuxPackages_xanmod.openafs_1_9 <https://gist.github.com/d99cd1be67d2767efeb04a3b14c49194>
- linuxPackages_xanmod.openrazer <https://gist.github.com/b03ff0c5a4f924f40ba199da18a23340>
- linuxPackages_xanmod.perf <https://gist.github.com/9ce28fa795e7bf91854fd4cec042d773>
- linuxPackages_xanmod.r8125 <https://gist.github.com/6c08c613bdb4e299bb09ebdf5f3714fe>
- linuxPackages_xanmod.r8168 <https://gist.github.com/7fbcc723ac272549bda277bdd1eb69d1>
- linuxPackages_xanmod.rtl8192eu <https://gist.github.com/0aa232c32c663e303c52de82048de0d5>
- linuxPackages_xanmod.rtl8723bs <https://gist.github.com/8c3240d88e3bbc7a942aef043624b1b1>
- linuxPackages_xanmod.rtl8812au <https://gist.github.com/9677b51cbf230f79f62f81fb1ddef62c>
- linuxPackages_xanmod.rtl8821ce <https://gist.github.com/88e35d3f353fd6fb443697d2a7eabd4c>
- linuxPackages_xanmod.rtl8821cu <https://gist.github.com/52ad888d99fbccdf0a1f3933c39f383f>
- linuxPackages_xanmod.rtl88x2bu <https://gist.github.com/f56f438e3eeffca74daba90107ca2324>
- linuxPackages_xanmod.rtw88 <https://gist.github.com/6c48fccb14e0097790a8a3fed65a7c30> (linuxPackages_xanmod.rtlwifi_new)
- linuxPackages_xanmod.sch_cake <https://gist.github.com/80b5dc2f240053c4e2318ea78033065a>
- linuxPackages_xanmod.systemtap <https://gist.github.com/ca65e66f9e8843889ebd0cc747f8eb79>
- linuxPackages_xanmod.tuxedo-keyboard <https://gist.github.com/c242b54e01726f764292802a52033b37>
- linuxPackages_xanmod.v4l2loopback <https://gist.github.com/7a12c47c1c2e8752ae50cd3cec93f529>
- linuxPackages_xanmod.vhba <https://gist.github.com/878bb969d6dc0db5f27b202322f3ea87>
- linuxPackages_xanmod.xpadneo <https://gist.github.com/6d52b5cb17d7b5f5a656d150bf0790c6>
- linuxPackages_xanmod.zfs <https://gist.github.com/fe8103148c825e039679d5484e036057> (linuxPackages_xanmod.zfsStable)
- linuxPackages_xanmod.zfsUnstable <https://gist.github.com/47a33bbcb73a2b3f62232aca7ee33e0f>

  1 package skipped due to time constraints:

- linuxPackages_xanmod.dpdk

  4 packages built successfully:

- linuxPackages_xanmod.cpupower
- linuxPackages_xanmod.hyperv-daemons
- linuxPackages_xanmod.tmon
- linuxPackages_xanmod.usbip

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
