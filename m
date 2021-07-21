From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod: 5.13.1 -> 5.13.4
Date: Wed, 21 Jul 2021 18:31:20 +0000
Message-ID: <130948.c884402785@nixpkgs.nixlore.dev>
In-Reply-To: <130948@nixpkgs.nixlore.dev>
References: <130948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130948#issuecomment-884402785
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130948` at 7955d988 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  47 packages failed to build:

- linuxPackages_xanmod.acpi_call <https://gist.github.com/30c7d7869449dd42f38edfa01147c5c2>
- linuxPackages_xanmod.akvcam <https://gist.github.com/a6374c5e0c9efc3d115f26a9ba08beb5>
- linuxPackages_xanmod.anbox <https://gist.github.com/e5d702b29977409644769fedf6bf0ee0>
- linuxPackages_xanmod.apfs <https://gist.github.com/5e23598146c9462adab1329efc1439e7>
- linuxPackages_xanmod.batman_adv <https://gist.github.com/725b074592dcfe535236681b1ecf5bae>
- linuxPackages_xanmod.bcc <https://gist.github.com/ff02e14fa3b4da7d7bb2cf8a49bd8879>
- linuxPackages_xanmod.can-isotp <https://gist.github.com/0985066820c765429f70f5e8ceb66f3a>
- linuxPackages_xanmod.cryptodev <https://gist.github.com/57ecee5dcc9e318ce66a553eeafe9bec>
- linuxPackages_xanmod.ddcci-driver <https://gist.github.com/3b05f2059dc488bd87ce4213971a9caa>
- linuxPackages_xanmod.digimend <https://gist.github.com/7d8bd1a567cc23cd1c2098b8c71812aa>
- linuxPackages_xanmod.ena <https://gist.github.com/07e96b32370e8368550f68047aab8300>
- linuxPackages_xanmod.evdi <https://gist.github.com/b61d08ec7b4d0a4fd0608cefdb901b01>
- linuxPackages_xanmod.fwts-efi-runtime <https://gist.github.com/f96d46b918f688d33818b57d1294a995>
- linuxPackages_xanmod.gcadapter-oc-kmod <https://gist.github.com/cd78441f2972d3d9e02fb7828712f39c>
- linuxPackages_xanmod.hid-nintendo <https://gist.github.com/b924ec926fe8ed164e0da08f2f1e3376>
- linuxPackages_xanmod.jool <https://gist.github.com/278753d7d2fef7fba2827f838cd93e14>
- linux_xanmod <https://gist.github.com/409bbfea52f98395242eea6861081c91> (linuxPackages_xanmod.kernel)
- linuxPackages_xanmod.lttng-modules <https://gist.github.com/9693b86e6ed6ca3477fea25959b35eaf>
- linuxPackages_xanmod.mba6x_bl <https://gist.github.com/3a205750d313f750c8942c48cb747fa9>
- linuxPackages_xanmod.mbp2018-bridge-drv <https://gist.github.com/d4d718c78b90f89f19bbf6e9dc80f5e0>
- linuxPackages_xanmod.mwprocapture <https://gist.github.com/6bc8d0fcc96791a94c780b758e82ee0e>
- linuxPackages_xanmod.mxu11x0 <https://gist.github.com/5530ef266ef6a1e2be6e5bff8a518c56>
- linuxPackages_xanmod.netatop <https://gist.github.com/0ebfd1d44bd3662042df9bde217698a8>
- linuxPackages_xanmod.oci-seccomp-bpf-hook <https://gist.github.com/19773da62d19a52635542d2e23d1dd85>
- linuxPackages_xanmod.openafs <https://gist.github.com/f587ac18bd9d5fcabfc9a67a1c956d55> (linuxPackages_xanmod.openafs_1_8)
- linuxPackages_xanmod.openafs_1_9 <https://gist.github.com/0c6c001b0bd948903920ed07bbb3dfce>
- linuxPackages_xanmod.openrazer <https://gist.github.com/d6f216b71b66b4f613dfeceb059efacc>
- linuxPackages_xanmod.perf <https://gist.github.com/abc6b644a634eb586903ecd5d100f032>
- linuxPackages_xanmod.r8125 <https://gist.github.com/61cf7c706d434633cc3ce839e45ee9a2>
- linuxPackages_xanmod.r8168 <https://gist.github.com/d9a85edeaf73161180b5c6cccb57f509>
- linuxPackages_xanmod.rtl8192eu <https://gist.github.com/b48afe2b52b6e1dbf474ff3d0ec28a51>
- linuxPackages_xanmod.rtl8723bs <https://gist.github.com/ea702357f5a2e76e00a651d46362f37c>
- linuxPackages_xanmod.rtl8812au <https://gist.github.com/bdbc30c6317b1bb94e75cf6f779add17>
- linuxPackages_xanmod.rtl8821ce <https://gist.github.com/769ff75f4507dffd5f21cd52d9cc031d>
- linuxPackages_xanmod.rtl8821cu <https://gist.github.com/027826c4262cfca4eb198410659844d5>
- linuxPackages_xanmod.rtl88x2bu <https://gist.github.com/1cab53d2c32b83a72f84a02bed2d8c49>
- linuxPackages_xanmod.rtw88 <https://gist.github.com/9c14e25e56ee05c8b23cf6f413d44956> (linuxPackages_xanmod.rtlwifi_new)
- linuxPackages_xanmod.rtw89 <https://gist.github.com/40a35e6103131aacaa7df0939314cd6f>
- linuxPackages_xanmod.sch_cake <https://gist.github.com/9aca0374d09ba58fa30cf4f3ca529570>
- linuxPackages_xanmod.systemtap <https://gist.github.com/59879a03314f478e04b56cee93d00366>
- linuxPackages_xanmod.tuxedo-keyboard <https://gist.github.com/2d00c913f6a368694b2965f00f121924>
- linuxPackages_xanmod.v4l2loopback <https://gist.github.com/e86a138e0c9e55e28ebd4c36f7d56cac>
- linuxPackages_xanmod.veikk-linux-driver <https://gist.github.com/b1ccee8a9cad2d28913208eeadc4ad5c>
- linuxPackages_xanmod.vhba <https://gist.github.com/1e955c38ca34910f3e206f783f461657>
- linuxPackages_xanmod.xmm7360-pci <https://gist.github.com/42a8b4a19e44c8174fd35c0a7e06873d>
- linuxPackages_xanmod.xpadneo <https://gist.github.com/1f1b051ba7cf913ecf0607c1af9c9071>
- linuxPackages_xanmod.zfs <https://gist.github.com/2090d1f4e2e7272a1a327857b4bf361f> (linuxPackages_xanmod.zfsStable ,linuxPackages_xanmod.zfsUnstable)

  1 package skipped due to time constraints:

- linuxPackages_xanmod.dpdk-kmods

  4 packages built successfully:

- linuxPackages_xanmod.cpupower
- linuxPackages_xanmod.hyperv-daemons
- linuxPackages_xanmod.tmon
- linuxPackages_xanmod.usbip

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
