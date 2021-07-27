From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod: 5.13.4 -> 5.13.5
Date: Tue, 27 Jul 2021 01:39:52 +0000
Message-ID: <131565.c887142697@nixpkgs.nixlore.dev>
In-Reply-To: <131565@nixpkgs.nixlore.dev>
References: <131565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131565#issuecomment-887142697
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131565` at 7144f0c1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  47 packages failed to build:

- linuxPackages_xanmod.acpi_call <https://gist.github.com/ff2cab34f84767ba4d6b3c3c03e84237>
- linuxPackages_xanmod.akvcam <https://gist.github.com/bf017d40f4237e8d20435ef592e1bbab>
- linuxPackages_xanmod.anbox <https://gist.github.com/e55c5f30b2771f4736efc420bd4f1078>
- linuxPackages_xanmod.apfs <https://gist.github.com/8d8c7666867d7565d4b9dc6f8256247d>
- linuxPackages_xanmod.batman_adv <https://gist.github.com/9bc3b018a65b2668cfcd733acc7e0ed3>
- linuxPackages_xanmod.bcc <https://gist.github.com/a2cfa216a2724cefc4d9d6b070994c07>
- linuxPackages_xanmod.can-isotp <https://gist.github.com/d825ef2a21e18ec3f06aecc670b6b7cf>
- linuxPackages_xanmod.cryptodev <https://gist.github.com/4aa7262f60833541fc6f15d3701c7b4a>
- linuxPackages_xanmod.ddcci-driver <https://gist.github.com/ae4ee33f00a34b31b3f672766cd5e62a>
- linuxPackages_xanmod.digimend <https://gist.github.com/7a6b3e8318de310893384b81b234b469>
- linuxPackages_xanmod.ena <https://gist.github.com/068fdbddbd0f4a989dde5994d25f6c0b>
- linuxPackages_xanmod.evdi <https://gist.github.com/045b89238460a2fa5ff564d9a31822ee>
- linuxPackages_xanmod.fwts-efi-runtime <https://gist.github.com/5ac8ce987779f14ad34392b54baaecd2>
- linuxPackages_xanmod.gcadapter-oc-kmod <https://gist.github.com/4950a181a34d564febb2e75fabc0c7c3>
- linuxPackages_xanmod.hid-nintendo <https://gist.github.com/a1e3fa4dbf259b14070d87d5efe3d2df>
- linuxPackages_xanmod.jool <https://gist.github.com/0240c2c5f65ae5f5ba970f5935721652>
- linux_xanmod <https://gist.github.com/376f573f3f5f26fdea1ecefb4e34e1af> (linuxPackages_xanmod.kernel)
- linuxPackages_xanmod.lttng-modules <https://gist.github.com/7c06f66cfc84a923c25d97655e535dc8>
- linuxPackages_xanmod.mba6x_bl <https://gist.github.com/3567b653e68f89e6b3229dda18470f38>
- linuxPackages_xanmod.mbp2018-bridge-drv <https://gist.github.com/b674ed9bbea875c4ceb3cf37aa9aa99c>
- linuxPackages_xanmod.mwprocapture <https://gist.github.com/43cc3deae9d47625e8d819b0ae6312d3>
- linuxPackages_xanmod.mxu11x0 <https://gist.github.com/f54cef8ad6cf1505a1854ea201265252>
- linuxPackages_xanmod.netatop <https://gist.github.com/1979ad4a10a447b1e734025cd168aa08>
- linuxPackages_xanmod.oci-seccomp-bpf-hook <https://gist.github.com/69b616a3da9af12e519572e672e1fb83>
- linuxPackages_xanmod.openafs <https://gist.github.com/2f20573e64f77e7a39f7b6debdfe331b> (linuxPackages_xanmod.openafs_1_8)
- linuxPackages_xanmod.openafs_1_9 <https://gist.github.com/5c5fdfa8f9d2fffd8ce9d0125aaee420>
- linuxPackages_xanmod.openrazer <https://gist.github.com/142e2f0b0d2d84989e98be5213374b76>
- linuxPackages_xanmod.perf <https://gist.github.com/28f85ce2835216f32754c33b0029a6bd>
- linuxPackages_xanmod.r8125 <https://gist.github.com/cae2bbc23ff2a5f64b7ded89956114c9>
- linuxPackages_xanmod.r8168 <https://gist.github.com/7777c17719bb677c721060c6a18dd0ae>
- linuxPackages_xanmod.rtl8192eu <https://gist.github.com/154b9e1e48063558d17c1eadfc357c31>
- linuxPackages_xanmod.rtl8723bs <https://gist.github.com/7139cf2c0145b1f019af9fef4f0250bb>
- linuxPackages_xanmod.rtl8812au <https://gist.github.com/cc2e29ea96372969a98839053704dc3b>
- linuxPackages_xanmod.rtl8821ce <https://gist.github.com/f8fb24560ec754fd3322e3f30f01ce5a>
- linuxPackages_xanmod.rtl8821cu <https://gist.github.com/c34c7fbee90d54f70818566836c7e5f2>
- linuxPackages_xanmod.rtl88x2bu <https://gist.github.com/7709358c76522f1cafc914b641191d73>
- linuxPackages_xanmod.rtw88 <https://gist.github.com/8cf7b492adad34861b94b1af2260947a> (linuxPackages_xanmod.rtlwifi_new)
- linuxPackages_xanmod.rtw89 <https://gist.github.com/c0c8a03a25bec349b328a058e08e6b83>
- linuxPackages_xanmod.sch_cake <https://gist.github.com/cfe1e4a60aed17971902678169a80cf9>
- linuxPackages_xanmod.systemtap <https://gist.github.com/5533db149771bb8317609906b01d324b>
- linuxPackages_xanmod.tuxedo-keyboard <https://gist.github.com/49b013228913f1ca766ac95cee15f5a8>
- linuxPackages_xanmod.v4l2loopback <https://gist.github.com/2a33102ba4eef4708edded1bb22e01c1>
- linuxPackages_xanmod.veikk-linux-driver <https://gist.github.com/f8065265c22b92a316632c2b20b8d6e3>
- linuxPackages_xanmod.vhba <https://gist.github.com/6cc67246e51211ecf793a644e2d5bf43>
- linuxPackages_xanmod.xmm7360-pci <https://gist.github.com/72255e712e8bac29888f9a731e989bd6>
- linuxPackages_xanmod.xpadneo <https://gist.github.com/f3eecff41f6a60f7d912bc9b6bfd2bcd>
- linuxPackages_xanmod.zfs <https://gist.github.com/1a4bb1ba744b3f2b138b15dc68cb6924> (linuxPackages_xanmod.zfsStable ,linuxPackages_xanmod.zfsUnstable)

  1 package skipped due to time constraints:

- linuxPackages_xanmod.dpdk-kmods

  4 packages built successfully:

- linuxPackages_xanmod.cpupower
- linuxPackages_xanmod.hyperv-daemons
- linuxPackages_xanmod.tmon
- linuxPackages_xanmod.usbip

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
