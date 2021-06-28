From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] linux_xanmod: match all features on homepage
Date: Mon, 28 Jun 2021 07:27:45 +0000
Message-ID: <128472.c869430515@nixpkgs.nixlore.dev>
In-Reply-To: <128472@nixpkgs.nixlore.dev>
References: <128472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128472#issuecomment-869430515
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128472` at ac698fe4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  43 packages failed to build:

- linuxPackages_xanmod.acpi_call <https://gist.github.com/b4895768743d906f726e7f737e9e7644>
- linuxPackages_xanmod.akvcam <https://gist.github.com/5590acff2368cda81a6319e83537c3a9>
- linuxPackages_xanmod.anbox <https://gist.github.com/c69fe7b8214874c33e6035f4d7103d0e>
- linuxPackages_xanmod.batman_adv <https://gist.github.com/37c775c55ec7edd6e0f135f6eea4e08e>
- linuxPackages_xanmod.bcc <https://gist.github.com/82c7ec5133c99bcfcd5f7757fd88a6a6>
- linuxPackages_xanmod.can-isotp <https://gist.github.com/c88094e250a6ce25896dc2e8b0c1a271>
- linuxPackages_xanmod.cryptodev <https://gist.github.com/05ff51710e7b26f4a2ea7b05af4c8701>
- linuxPackages_xanmod.ddcci-driver <https://gist.github.com/ce4f908b40a6425d08b48625fc3521b8>
- linuxPackages_xanmod.digimend <https://gist.github.com/cf4641f6cf76d2a4836c5aabd57858de>
- linuxPackages_xanmod.ena <https://gist.github.com/f8c6328e526232a887abcd0b616cefca>
- linuxPackages_xanmod.evdi <https://gist.github.com/a6dd3c3e904b08019dd08c058ea81aa5>
- linuxPackages_xanmod.fwts-efi-runtime <https://gist.github.com/064e73ad7d3c734847792b3da42913e0>
- linuxPackages_xanmod.gcadapter-oc-kmod <https://gist.github.com/6a753e827b2851be5352a68450acbac8>
- linuxPackages_xanmod.hid-nintendo <https://gist.github.com/82db9bf9ac7cc2b8624ec3255f225a2e>
- linuxPackages_xanmod.jool <https://gist.github.com/5ffb9429d25ed412052f495a94862f86>
- linux_xanmod <https://gist.github.com/025abc3ff4dec679d1faed7919ede034> (linuxPackages_xanmod.kernel)
- linuxPackages_xanmod.lttng-modules <https://gist.github.com/b9899517dcd1e80c57020f344899d3e9>
- linuxPackages_xanmod.mba6x_bl <https://gist.github.com/5466e93730624bcb171ba20c2b0df283>
- linuxPackages_xanmod.mbp2018-bridge-drv <https://gist.github.com/c123283ed61b04220a041464c5dbfde9>
- linuxPackages_xanmod.mwprocapture <https://gist.github.com/e8cca07a3686be0ab7838a3c04c4bf1b>
- linuxPackages_xanmod.mxu11x0 <https://gist.github.com/b61a9c21f15ee56eed027fadc6248cf7>
- linuxPackages_xanmod.netatop <https://gist.github.com/08fc4f9ec50e2574179cdb51f8412636>
- linuxPackages_xanmod.oci-seccomp-bpf-hook <https://gist.github.com/5ed456e98b65ce9663b1d029b4ca36bf>
- linuxPackages_xanmod.openafs <https://gist.github.com/25395257a406205fa4a3ce609a165e39> (linuxPackages_xanmod.openafs_1_8)
- linuxPackages_xanmod.openafs_1_9 <https://gist.github.com/d93fd1529ff1a6ab922b411feac06519>
- linuxPackages_xanmod.openrazer <https://gist.github.com/8d8c35f97638d52f494a0aff5bfba93d>
- linuxPackages_xanmod.r8125 <https://gist.github.com/a405032f0896cd9eb625dff1f2fc0a50>
- linuxPackages_xanmod.r8168 <https://gist.github.com/3a66228347ece5622d8cbf383c383b17>
- linuxPackages_xanmod.rtl8192eu <https://gist.github.com/5fbf176a14476706d9a6e5a495f61986>
- linuxPackages_xanmod.rtl8723bs <https://gist.github.com/9222ef5b18ab1711a8d6230800f82023>
- linuxPackages_xanmod.rtl8812au <https://gist.github.com/6b7d81ccea6057fa96378c406086c4ad>
- linuxPackages_xanmod.rtl8821ce <https://gist.github.com/83f6794323280c9da21b03287512c442>
- linuxPackages_xanmod.rtl8821cu <https://gist.github.com/0721f8951a68a97e811e0b9c5c4c9b8b>
- linuxPackages_xanmod.rtl88x2bu <https://gist.github.com/608ac79b3927a702b284ebc44771c589>
- linuxPackages_xanmod.rtw88 <https://gist.github.com/c1e467d876b938674e6aa9d666303aec> (linuxPackages_xanmod.rtlwifi_new)
- linuxPackages_xanmod.sch_cake <https://gist.github.com/c401c752b417472db3a261a971463026>
- linuxPackages_xanmod.systemtap <https://gist.github.com/c4dcd4d3f77c2ea7bd99d447a24bade9>
- linuxPackages_xanmod.tuxedo-keyboard <https://gist.github.com/e3d24a2d3050b7dcf91764e082a44033>
- linuxPackages_xanmod.v4l2loopback <https://gist.github.com/5bf804fb4eaca9693874d60eb7f0927c>
- linuxPackages_xanmod.vhba <https://gist.github.com/832ff212673339eda8f2bda7be555f4e>
- linuxPackages_xanmod.xpadneo <https://gist.github.com/d2305311a07af533879b8978f8e5aab5>
- linuxPackages_xanmod.zfs <https://gist.github.com/652d2360116a95d49b1e639c5a81e526> (linuxPackages_xanmod.zfsStable)
- linuxPackages_xanmod.zfsUnstable <https://gist.github.com/7b6c7152cad720d3849275be29c6c2cd>

  1 package skipped due to time constraints:

- linuxPackages_xanmod.dpdk

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
