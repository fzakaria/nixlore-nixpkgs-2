From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-21.05] linux_xanmod: match features on homepage
Date: Sat, 26 Jun 2021 22:35:07 +0000
Message-ID: <128218.c869069568@nixpkgs.nixlore.dev>
In-Reply-To: <128218@nixpkgs.nixlore.dev>
References: <128218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128218#issuecomment-869069568
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128218` at ff3154a4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  43 packages failed to build:

- linuxPackages_xanmod.acpi_call <https://gist.github.com/470c1566cb990469d0a2e8804ee5311e>
- linuxPackages_xanmod.akvcam <https://gist.github.com/e935e17d71fa82cde350a70509154ef6>
- linuxPackages_xanmod.anbox <https://gist.github.com/970f774d95b6c2acd815a95cabc0eda2>
- linuxPackages_xanmod.batman_adv <https://gist.github.com/95cca569e3f52d8b13a60ea9a6d1c82d>
- linuxPackages_xanmod.bcc <https://gist.github.com/31fcfd674183eae12829a9a1e2a8539b>
- linuxPackages_xanmod.can-isotp <https://gist.github.com/d7692dc56e45e7c72a2ffaaf7c03e679>
- linuxPackages_xanmod.cryptodev <https://gist.github.com/780dd44833d087776efbd91b97aad446>
- linuxPackages_xanmod.ddcci-driver <https://gist.github.com/eb6ee9c299b1bb6fcf6426f1d7b40eda>
- linuxPackages_xanmod.digimend <https://gist.github.com/b6fd97120375426373c478f89052a509>
- linuxPackages_xanmod.ena <https://gist.github.com/ef5629c4935fb53793ce975ee46bc2bd>
- linuxPackages_xanmod.evdi <https://gist.github.com/a3ed11a65d86ab37664e72c7efdb1e58>
- linuxPackages_xanmod.fwts-efi-runtime <https://gist.github.com/828323a6717c91bb55b848b6e5f81a0d>
- linuxPackages_xanmod.gcadapter-oc-kmod <https://gist.github.com/6ec02f3b7ea9fd4389ca6ca547d9807d>
- linuxPackages_xanmod.hid-nintendo <https://gist.github.com/9d562fcf2b18d343a87ef8b1b29c2f84>
- linuxPackages_xanmod.jool <https://gist.github.com/6a820550d9ea06f1f44787598ab0b7a8>
- linux_xanmod <https://gist.github.com/7d435f0baea9f615be96c4cf4dc48bf8> (linuxPackages_xanmod.kernel)
- linuxPackages_xanmod.lttng-modules <https://gist.github.com/abb95e7805efb089c1cc5c777c104533>
- linuxPackages_xanmod.mba6x_bl <https://gist.github.com/7ab89860d96b47fe2677cbb55aab825f>
- linuxPackages_xanmod.mbp2018-bridge-drv <https://gist.github.com/69edcb1d2ea8e82ab99bcd2aa23e17be>
- linuxPackages_xanmod.mwprocapture <https://gist.github.com/afd07b75e3ece2a68114d96f0344f50a>
- linuxPackages_xanmod.mxu11x0 <https://gist.github.com/9e643e1e8c77e94a16c868c831124535>
- linuxPackages_xanmod.netatop <https://gist.github.com/eaf60f4088e456d8179a28635c356f38>
- linuxPackages_xanmod.oci-seccomp-bpf-hook <https://gist.github.com/ecf0b39bcf4b65556bd99ddfce15502c>
- linuxPackages_xanmod.openafs <https://gist.github.com/7d08c7771c7ecda56eeecd4bb7e316e9> (linuxPackages_xanmod.openafs_1_8)
- linuxPackages_xanmod.openafs_1_9 <https://gist.github.com/6ba00c182cc792ddbe9b254d8a41bc9d>
- linuxPackages_xanmod.openrazer <https://gist.github.com/c00eb9752f7345be5f31ffdb3065951c>
- linuxPackages_xanmod.r8125 <https://gist.github.com/a534ab9915fc4c26e49033543decaee4>
- linuxPackages_xanmod.r8168 <https://gist.github.com/27a16c583865919231b93155dcb26eb5>
- linuxPackages_xanmod.rtl8192eu <https://gist.github.com/25b478e5df7c7096dd22eef590db94d2>
- linuxPackages_xanmod.rtl8723bs <https://gist.github.com/715a9ad596f8c478695852d642cf5fcd>
- linuxPackages_xanmod.rtl8812au <https://gist.github.com/46fe64c0fbf1d2590dfb3a99b0cbd56e>
- linuxPackages_xanmod.rtl8821ce <https://gist.github.com/a8a4ea4a62895a05d22857cb389bcd08>
- linuxPackages_xanmod.rtl8821cu <https://gist.github.com/5288566e31c49d2ea3825dc3ee1c5e28>
- linuxPackages_xanmod.rtl88x2bu <https://gist.github.com/0a84a09db03dec46d2c6ad22143c153d>
- linuxPackages_xanmod.rtw88 <https://gist.github.com/ae9eae3aef672b832840283a11fb38a2> (linuxPackages_xanmod.rtlwifi_new)
- linuxPackages_xanmod.sch_cake <https://gist.github.com/010a5166625c70788a4cd40a76981203>
- linuxPackages_xanmod.systemtap <https://gist.github.com/e0b35fbd24c20852a30ede8b6bfaafb2>
- linuxPackages_xanmod.tuxedo-keyboard <https://gist.github.com/b53d7f38ecaf7bdd0e03c30dfc85df70>
- linuxPackages_xanmod.v4l2loopback <https://gist.github.com/63d7b4d2fda8a0bc70d750b38a555ae1>
- linuxPackages_xanmod.vhba <https://gist.github.com/2b83fb570bfaafc77be1bee92ad9181f>
- linuxPackages_xanmod.xpadneo <https://gist.github.com/cc8f781513136915a3b91c8a4744b31f>
- linuxPackages_xanmod.zfs <https://gist.github.com/b13cdfb310d6c749fbfe8f748294f32c> (linuxPackages_xanmod.zfsStable)
- linuxPackages_xanmod.zfsUnstable <https://gist.github.com/77b48c7a846e97bbb4098e7d14e7ed39>

  1 package skipped due to time constraints:

- linuxPackages_xanmod.dpdk

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
