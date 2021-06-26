From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod: match all features on homepage
Date: Sat, 26 Jun 2021 22:22:11 +0000
Message-ID: <128252.c869068338@nixpkgs.nixlore.dev>
In-Reply-To: <128252@nixpkgs.nixlore.dev>
References: <128252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128252#issuecomment-869068338
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128252` at 6f1dfda7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  42 packages failed to build:

- linuxPackages_xanmod.acpi_call <https://gist.github.com/91d4ab544b006e700864da2b3ae62086>
- linuxPackages_xanmod.akvcam <https://gist.github.com/b76e3bf7194ac40c42e1b6f2a06f2863>
- linuxPackages_xanmod.anbox <https://gist.github.com/41e5f46e6d58175c20cfc2980d111e86>
- linuxPackages_xanmod.apfs <https://gist.github.com/5fef6b7ea28613b76c30038423ae35b8>
- linuxPackages_xanmod.batman_adv <https://gist.github.com/b9b07189c34a8fe59b4c72ed5346f106>
- linuxPackages_xanmod.bcc <https://gist.github.com/c223cb1d9df9acc00f79a121e01b36d1>
- linuxPackages_xanmod.can-isotp <https://gist.github.com/0b5847a48e9169a0b411e4a707a0cb81>
- linuxPackages_xanmod.cryptodev <https://gist.github.com/7bb1708fcb709b1487d45c6381287e6e>
- linuxPackages_xanmod.ddcci-driver <https://gist.github.com/276d6e305fd815a74c58129144b9709b>
- linuxPackages_xanmod.digimend <https://gist.github.com/1e2f5d6be9420464f3ecd085bc5ac01c>
- linuxPackages_xanmod.ena <https://gist.github.com/4074c6599fe3d22837f649b79ef7f932>
- linuxPackages_xanmod.evdi <https://gist.github.com/372e9deb1402f1077e2e2759b763f233>
- linuxPackages_xanmod.fwts-efi-runtime <https://gist.github.com/ed9b9a79dcaad1f2d7c0cd0b29123791>
- linuxPackages_xanmod.gcadapter-oc-kmod <https://gist.github.com/3859946a1eb828617ecac2ddf055be5c>
- linuxPackages_xanmod.hid-nintendo <https://gist.github.com/9e527a9d62dd4f21843c97f5fce1d76b>
- linuxPackages_xanmod.jool <https://gist.github.com/2f1297842392133e75b6afafbbdeda82>
- linux_xanmod <https://gist.github.com/f2206e3becad3e25fce858596500a36e> (linuxPackages_xanmod.kernel)
- linuxPackages_xanmod.lttng-modules <https://gist.github.com/7d476e8c6c9f6f0190e34d4d992eeff0>
- linuxPackages_xanmod.mba6x_bl <https://gist.github.com/2560749e099bd5297277e91a3734e59f>
- linuxPackages_xanmod.mbp2018-bridge-drv <https://gist.github.com/5c577237ee86a825f22c076af916d8f7>
- linuxPackages_xanmod.mwprocapture <https://gist.github.com/7191151427467537ba3acfe852cefc9e>
- linuxPackages_xanmod.mxu11x0 <https://gist.github.com/beefe68aaf87133d05efbbb331df5943>
- linuxPackages_xanmod.netatop <https://gist.github.com/b0150962f7585e1f0ac17b7d385dbf2d>
- linuxPackages_xanmod.oci-seccomp-bpf-hook <https://gist.github.com/eac31567bb31be71fcae99dfe46daa15>
- linuxPackages_xanmod.openrazer <https://gist.github.com/485305c5afcc76b1273e64d73d922dee>
- linuxPackages_xanmod.r8125 <https://gist.github.com/f78c508acbb205327a9176a1a94f2ef6>
- linuxPackages_xanmod.r8168 <https://gist.github.com/51c1af29fec58140deaeab219f43ef1c>
- linuxPackages_xanmod.rtl8192eu <https://gist.github.com/4896c88d98dc12b1c9d016f9f9baf579>
- linuxPackages_xanmod.rtl8723bs <https://gist.github.com/f5198365a7d7d6a7e1e7059cc939efa9>
- linuxPackages_xanmod.rtl8812au <https://gist.github.com/a6a737e3660daf8e707a59e04faf2a1d>
- linuxPackages_xanmod.rtl8821ce <https://gist.github.com/a3609fbb216c6460e74a52e42b20bbfd>
- linuxPackages_xanmod.rtl88x2bu <https://gist.github.com/8798770ed20a7f7d3ee1a83ec5363a6e>
- linuxPackages_xanmod.rtw88 <https://gist.github.com/af2c655ddd4828419deb76729de50349> (linuxPackages_xanmod.rtlwifi_new)
- linuxPackages_xanmod.sch_cake <https://gist.github.com/93ff9e2f16eebc8dfe1a35654c6407ab>
- linuxPackages_xanmod.systemtap <https://gist.github.com/069bd2a3f8c6940e94aff5a804772ed2>
- linuxPackages_xanmod.tuxedo-keyboard <https://gist.github.com/fcb50929e59165aa2c59c53e986b0765>
- linuxPackages_xanmod.v4l2loopback <https://gist.github.com/208c8a20776f3d23e7e5e4940da184a3>
- linuxPackages_xanmod.veikk-linux-driver <https://gist.github.com/91bff484ed365a93a8afcf2c3c33d26c>
- linuxPackages_xanmod.vhba <https://gist.github.com/24192e465d8bd004e33dfee9e99555b2>
- linuxPackages_xanmod.xpadneo <https://gist.github.com/aab7b8a34796e05c831e031fee14d842>
- linuxPackages_xanmod.zfs <https://gist.github.com/f34155b000e687428c4d0e04095a5cfd> (linuxPackages_xanmod.zfsStable)
- linuxPackages_xanmod.zfsUnstable <https://gist.github.com/fee9f69d2281ed7942afc6ef1a8a4f70>

  4 packages skipped due to time constraints:

- linuxPackages_xanmod.dpdk-kmods
- linuxPackages_xanmod.openafs (linuxPackages_xanmod.openafs_1_8)
- linuxPackages_xanmod.openafs_1_9
- linuxPackages_xanmod.rtl8821cu

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
