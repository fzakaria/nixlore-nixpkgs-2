From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] linux_xanmod: 5.12.12 -> 5.12.13
Date: Fri, 25 Jun 2021 00:09:14 +0000
Message-ID: <128006.c868087009@nixpkgs.nixlore.dev>
In-Reply-To: <128006@nixpkgs.nixlore.dev>
References: <128006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128006#issuecomment-868087009
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128006` at cbf02c1c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  41 packages failed to build:

- linuxPackages_xanmod.acpi_call <https://gist.github.com/d30247783af78111e440ec593c0530b7>
- linuxPackages_xanmod.akvcam <https://gist.github.com/8abc6f9af8faccc51ee6e0f88e3ba619>
- linuxPackages_xanmod.anbox <https://gist.github.com/80ab84468c83bb389125247057b361d6>
- linuxPackages_xanmod.batman_adv <https://gist.github.com/8201a1e0475bcb6df33e42ef0aca9b35>
- linuxPackages_xanmod.bcc <https://gist.github.com/6e8cd029c3826e8d3098ae0717b2db94>
- linuxPackages_xanmod.can-isotp <https://gist.github.com/6bd188678efb2ccfd458bc9c4cd68d62>
- linuxPackages_xanmod.cryptodev <https://gist.github.com/e5161d1fbcce021ac59dbf0afa66cdc1>
- linuxPackages_xanmod.ddcci-driver <https://gist.github.com/4cdf17257ce690de32cc9b419fb7ea6a>
- linuxPackages_xanmod.digimend <https://gist.github.com/0fe9357ba629714fbc3033eeec3645ca>
- linuxPackages_xanmod.ena <https://gist.github.com/1c051a83d8a3048059fc19167228af6b>
- linuxPackages_xanmod.evdi <https://gist.github.com/f8f2855a015961ad70627dd38f5d2941>
- linuxPackages_xanmod.fwts-efi-runtime <https://gist.github.com/8a0b4bf9fbe233a781d31b1fd48544eb>
- linuxPackages_xanmod.gcadapter-oc-kmod <https://gist.github.com/037ace93ceada07d357e441662bfdd42>
- linuxPackages_xanmod.hid-nintendo <https://gist.github.com/5991d618ff5d8b3bc5e133beabe36046>
- linuxPackages_xanmod.jool <https://gist.github.com/632e4240d325ef45e3be1a04669aa8ef>
- linux_xanmod <https://gist.github.com/b6b0bffb12edc28070e1c4ded288ff8c> (linuxPackages_xanmod.kernel)
- linuxPackages_xanmod.lttng-modules <https://gist.github.com/95f8e370eb7738503a5d4900ed5cbcbb>
- linuxPackages_xanmod.mba6x_bl <https://gist.github.com/4d35a319ec3a205796b77309f19c925f>
- linuxPackages_xanmod.mbp2018-bridge-drv <https://gist.github.com/7212aeb448b2208c7bb34218099c697b>
- linuxPackages_xanmod.mwprocapture <https://gist.github.com/cf814b5392c4ed33c6b603d3566b76cf>
- linuxPackages_xanmod.mxu11x0 <https://gist.github.com/f912c8ab86b08a108771ef14d651022a>
- linuxPackages_xanmod.netatop <https://gist.github.com/22a466659c718ee0913ada94f290fb7b>
- linuxPackages_xanmod.oci-seccomp-bpf-hook <https://gist.github.com/a175391455956b7c98ffb4162e19def5>
- linuxPackages_xanmod.openrazer <https://gist.github.com/5d91f8deb3c067df304ce7953674a6b2>
- linuxPackages_xanmod.perf <https://gist.github.com/3528b88265d33888dcb5d4bccf7a162d>
- linuxPackages_xanmod.r8125 <https://gist.github.com/aa63e14110d99e87aed4501788354103>
- linuxPackages_xanmod.r8168 <https://gist.github.com/c792eade3658f44969280f7d60e8a280>
- linuxPackages_xanmod.rtl8192eu <https://gist.github.com/34fedee0fc1be8323e2609b662ba13d6>
- linuxPackages_xanmod.rtl8723bs <https://gist.github.com/fb59d095201d85dccfa8a2a13b259b31>
- linuxPackages_xanmod.rtl8812au <https://gist.github.com/8102aac87e36aded30f4a64b7ef1a7d7>
- linuxPackages_xanmod.rtl8821ce <https://gist.github.com/c167c824e1540d96951e7a6a1665ed2c>
- linuxPackages_xanmod.rtl8821cu <https://gist.github.com/35de4d446720e06a9db617c3f4d35900>
- linuxPackages_xanmod.rtl88x2bu <https://gist.github.com/64c407b6e297845115b5386f56574a3f>
- linuxPackages_xanmod.rtw88 <https://gist.github.com/cdfa30c9dae2a3899feecc773560dafd> (linuxPackages_xanmod.rtlwifi_new)
- linuxPackages_xanmod.sch_cake <https://gist.github.com/7bc354b2dc3505efca1395c949e27b76>
- linuxPackages_xanmod.systemtap <https://gist.github.com/d457e9ed162eb25846a558af00610356>
- linuxPackages_xanmod.tuxedo-keyboard <https://gist.github.com/6455a07d0fac24d6f4a62fea8cf358e6>
- linuxPackages_xanmod.v4l2loopback <https://gist.github.com/84ba2b225f65c2fff953d252be93af13>
- linuxPackages_xanmod.vhba <https://gist.github.com/86bd98529d23ef8a6a975987a570da0c>
- linuxPackages_xanmod.xpadneo <https://gist.github.com/bbd7a1dffbd27b666b9cf0611304f814>
- linuxPackages_xanmod.zfs <https://gist.github.com/ac8381808c52d3628589421308897eca> (linuxPackages_xanmod.zfsStable)

  4 packages skipped due to time constraints:

- linuxPackages_xanmod.dpdk
- linuxPackages_xanmod.openafs (linuxPackages_xanmod.openafs_1_8)
- linuxPackages_xanmod.openafs_1_9
- linuxPackages_xanmod.zfsUnstable

  4 packages built successfully:

- linuxPackages_xanmod.cpupower
- linuxPackages_xanmod.hyperv-daemons
- linuxPackages_xanmod.tmon
- linuxPackages_xanmod.usbip

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
