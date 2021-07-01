From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod: 5.12.13 -> 5.13.0
Date: Thu, 01 Jul 2021 16:36:03 +0000
Message-ID: <128842.c872392020@nixpkgs.nixlore.dev>
In-Reply-To: <128842@nixpkgs.nixlore.dev>
References: <128842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128842#issuecomment-872392020
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128842` at 3c36e811 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  46 packages failed to build:

- linuxPackages_xanmod.acpi_call <https://gist.github.com/a667b0da69c01586d6573e97fac22b4d>
- linuxPackages_xanmod.akvcam <https://gist.github.com/44738eaf04e3f7445bb9a252a7b369fb>
- linuxPackages_xanmod.anbox <https://gist.github.com/25753d2b322b8fa146db566807c91606>
- linuxPackages_xanmod.apfs <https://gist.github.com/78add37193868873d2690ea36e4fb478>
- linuxPackages_xanmod.batman_adv <https://gist.github.com/0b88354a688e66ad522c616451ca2141>
- linuxPackages_xanmod.bcc <https://gist.github.com/e77c8ff4118ec48631af56c3503352ce>
- linuxPackages_xanmod.can-isotp <https://gist.github.com/365868d7a2cad85a5066a301d77175ac>
- linuxPackages_xanmod.cryptodev <https://gist.github.com/06be770f339d282ad9faba61446ca443>
- linuxPackages_xanmod.ddcci-driver <https://gist.github.com/69209b9664b63c2bdd51212072f9a9bb>
- linuxPackages_xanmod.digimend <https://gist.github.com/ed796971bd3f1cad964d1b1ab5eb7937>
- linuxPackages_xanmod.ena <https://gist.github.com/a999799d3761bee1fa0425acc8646a20>
- linuxPackages_xanmod.evdi <https://gist.github.com/768d2a1b5df938993772cebfd53c58b9>
- linuxPackages_xanmod.fwts-efi-runtime <https://gist.github.com/3d84cd990ab6830c3508976441e4beda>
- linuxPackages_xanmod.gcadapter-oc-kmod <https://gist.github.com/b566c9c0053acbc989ec4970f3234c73>
- linuxPackages_xanmod.hid-nintendo <https://gist.github.com/b914a7e47cbaa514a8edc31061576c98>
- linuxPackages_xanmod.jool <https://gist.github.com/0c1a4e0316d21eb23a5f4e1c34931741>
- linux_xanmod <https://gist.github.com/af3d231ad2b373e6f5ca02858867f712> (linuxPackages_xanmod.kernel)
- linuxPackages_xanmod.lttng-modules <https://gist.github.com/fafbe89b8714692b09699e3943de8418>
- linuxPackages_xanmod.mba6x_bl <https://gist.github.com/169711fa94a543583bb30b18d2980641>
- linuxPackages_xanmod.mbp2018-bridge-drv <https://gist.github.com/c8e933351e396a3310a45c8fcf2ad751>
- linuxPackages_xanmod.mwprocapture <https://gist.github.com/d3518fd51240eb989f5a953f8e1f132a>
- linuxPackages_xanmod.mxu11x0 <https://gist.github.com/b7d7841bf60f0e9f2a022946452bb388>
- linuxPackages_xanmod.netatop <https://gist.github.com/63820dda75b438adb752cc0f14e897e6>
- linuxPackages_xanmod.oci-seccomp-bpf-hook <https://gist.github.com/e900b11f27847e0e73412d59b2cb1258>
- linuxPackages_xanmod.openafs <https://gist.github.com/8ced63f2ea08cd83b42df6f3006d0e18> (linuxPackages_xanmod.openafs_1_8)
- linuxPackages_xanmod.openafs_1_9 <https://gist.github.com/21dbfcc0f173473e0f117b568aeb56b6>
- linuxPackages_xanmod.openrazer <https://gist.github.com/1e1a5e2e5c2013ca340e695c57a8435a>
- linuxPackages_xanmod.perf <https://gist.github.com/be2916737cdfdc13ca5fe0e4ed26dd99>
- linuxPackages_xanmod.r8125 <https://gist.github.com/cd26317fd92e13e1d6866388455a54fe>
- linuxPackages_xanmod.r8168 <https://gist.github.com/90339763ce9235d120d171890e050007>
- linuxPackages_xanmod.rtl8192eu <https://gist.github.com/4b316ac4d9dcb10c27f2148176dc9c12>
- linuxPackages_xanmod.rtl8723bs <https://gist.github.com/cf9b95a1f5306e3c41f9f5d05d82080f>
- linuxPackages_xanmod.rtl8812au <https://gist.github.com/321930c7a9ced306cd0e76d9a4841518>
- linuxPackages_xanmod.rtl8821ce <https://gist.github.com/e5554006b87fa5cda052966e916cd88f>
- linuxPackages_xanmod.rtl8821cu <https://gist.github.com/aca90702230f20669158f53d948faf38>
- linuxPackages_xanmod.rtl88x2bu <https://gist.github.com/cbc58da62066d7133aade30052b8eae8>
- linuxPackages_xanmod.rtw88 <https://gist.github.com/71ad50557a8ae676f5bd8741c9c3b848> (linuxPackages_xanmod.rtlwifi_new)
- linuxPackages_xanmod.sch_cake <https://gist.github.com/a7606275b7ef79d0f9a4dc7d8f7694af>
- linuxPackages_xanmod.systemtap <https://gist.github.com/c4056d2cd7197f4739beefb246877fb5>
- linuxPackages_xanmod.tuxedo-keyboard <https://gist.github.com/ae625e21c5df747778d93dab4546d032>
- linuxPackages_xanmod.v4l2loopback <https://gist.github.com/23f408d53e89172f8f50088a986487d2>
- linuxPackages_xanmod.veikk-linux-driver <https://gist.github.com/0fa4e77ecd1062387c4b214e06d27c9b>
- linuxPackages_xanmod.vhba <https://gist.github.com/91d859b7ce9b32e0fa37264cea7dc00a>
- linuxPackages_xanmod.xpadneo <https://gist.github.com/a14a443898e3297bd0164be5231b4fb1>
- linuxPackages_xanmod.zfs <https://gist.github.com/6918af4a36b09539fa0cc4555239957d> (linuxPackages_xanmod.zfsStable)
- linuxPackages_xanmod.zfsUnstable <https://gist.github.com/533cf1eaf0d0c8f5ae30c0407637131d>

  1 package skipped due to time constraints:

- linuxPackages_xanmod.dpdk-kmods

  4 packages built successfully:

- linuxPackages_xanmod.cpupower
- linuxPackages_xanmod.hyperv-daemons
- linuxPackages_xanmod.tmon
- linuxPackages_xanmod.usbip

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
