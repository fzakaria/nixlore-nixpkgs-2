From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-20.09] openssh: 8.4p1 -> 8.5p1 and mark CVE-2021-28041
Date: Mon, 15 Mar 2021 16:43:36 +0000
Message-ID: <116431.c799569527@nixpkgs.nixlore.dev>
In-Reply-To: <116431@nixpkgs.nixlore.dev>
References: <116431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116431#issuecomment-799569527
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116431` at 86f8de44 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  188 packages marked as broken and skipped:

- Literate
- agdaPackages.iowa-stdlib
- anki
- ankisyncd
- apostrophe
- appleseed
- asymptote
- autotrace
- bareos
- betaflight-configurator
- ...

  3 packages failed to build (new failures):

- jetbrains.datagrip <https://gist.github.com/01fb55de2fea38a7be8b2d793f4ef086>
- jetbrains.phpstorm <https://gist.github.com/fa9145c3de6e8f172c7e69b94bb8fa14>
- jetbrains.ruby-mine <https://gist.github.com/0d3db78c0ca8f212cde88c09ed686cda>

  1843 packages skipped due to time constraints:

- abiword
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aerc
- aesop
- afew
- agda-pkg
- agdaPackages.agda-categories
- agdaPackages.agda-prelude
- agdaPackages.cubical
- ...

  110 packages built successfully:

- automirror <https://gist.github.com/c4d5ca81f97a5263f1dd7e9a978d9b84>
- backintime-common <https://gist.github.com/7687fa4dac643fa35a0eadb77f241616>
- bundix <https://gist.github.com/7b7790d59dbbbb67741380f7e3460356>
- cargo <https://gist.github.com/0a40bb002935ec38aae7e23370fd0952>
- colord <https://gist.github.com/998b85cb58d83f93865bfcc1d5847a37>
- djvulibre <https://gist.github.com/0a06b184d86fb1d76f440c5dbaa2809f>
- electron_9 <https://gist.github.com/b58d6f081a15441a6b31a3a39528c965>
- fileshare <https://gist.github.com/fec03f7ce0ef2ba53e6660eddf76430a>
- gcab <https://gist.github.com/01a8dd837cc3e2424649de2deaa63763>
- gibo <https://gist.github.com/70483d8f9eb979d457dceb2c9a69f31e>
- git <https://gist.github.com/cc8a6c5ed47319ab3eae342cea957025> (gitAndTools.git)
- git-latexdiff <https://gist.github.com/bea8144633b42bc0a096ff9d3cb00e41>
- git-quick-stats <https://gist.github.com/1617ea0fec5287caf54887b38df7aac6>
- git-secret <https://gist.github.com/cc6f7525017f8d8d33972e400cd26d8f> (gitAndTools.git-secret)
- git-secrets <https://gist.github.com/b6164cb9955df562ac5ec13b5f4edc5a> (gitAndTools.git-secrets)
- gitAndTools.darcsToGit <https://gist.github.com/302e5ef3df2dea3114cccbceb6186e53> (gitAndTools.darcs-to-git)
- gitAndTools.diff-so-fancy <https://gist.github.com/f5d0e5cda45733f5cb204bb46293a66e>
- gitAndTools.git-octopus <https://gist.github.com/b8ce5c1d447e2a185fa7dcb863361c78>
- gitAndTools.git-open <https://gist.github.com/14582d14d32042db16d119bfffa07aa6>
- gitAndTools.git-recent <https://gist.github.com/39c0b4bf849e80e2c24e894d263eb948>
- gitAndTools.git-reparent <https://gist.github.com/5ba479a1774918b565f5b88000bf796b>
- gitAndTools.git-standup <https://gist.github.com/8d830339809a9b9d54f82e72f5c117ab>
- gitAndTools.git-subrepo <https://gist.github.com/8d0bd94ed56d265b45186ae21765c5ef>
- gitAndTools.git-sync <https://gist.github.com/b327ff9cd7202d2384a4a378003662a4>
- gitAndTools.git-test <https://gist.github.com/06e6b562906b4337ae9aeb621480b645>
- gitAndTools.gitflow <https://gist.github.com/4c81b30849762c9c35279a4cdb20d982>
- gitAndTools.topGit <https://gist.github.com/e3ff5efd21052acaa69314cebc488d53> (gitAndTools.top-git)
- transcrypt <https://gist.github.com/3f71fb5f48df247a5df0a5c9b2583ba3> (gitAndTools.transcrypt)
- gitRepo <https://gist.github.com/7088a81025aa7cd56452200951b7312d>
- gitolite <https://gist.github.com/0d392bf060b10a8fe150bff060d20ef2>
- gitweb <https://gist.github.com/a9fb317283c7fbf95504cef12dbfe8d5>
- gvfs <https://gist.github.com/60d0297145da5f5668be90807862780a> (gnome2.gvfs)
- gnome3.defaultIconTheme <https://gist.github.com/a4944bfc4a235345a92c2bda155cbbff> (gnome3.adwaita-icon-theme)
- libgnomekbd <https://gist.github.com/b2f31e559005961f729beb2f0d3e59ff> (gnome3.libgnomekbd)
- librsvg <https://gist.github.com/db27fef3d8e0ed2e0b7b70692c339108> (gnome3.librsvg)
- gnome3.zenity <https://gist.github.com/f0cb1ca9ef76be2cfb064da043b68c62>
- go2nix <https://gist.github.com/829eb37c46e8405d2806ef928041c789>
- gollum <https://gist.github.com/08e2d290fa75c1f64e156dc7e35cf4ef>
- ham <https://gist.github.com/6c6a40fc90e5e4bfc9497391d2263f20> (perl532Packages.ham)
- hss <https://gist.github.com/9fb1d9de048d8a41cbe505c2fb595330>
- iceshelf <https://gist.github.com/a9fb66508114e3b7d78adf490293baad>
- iconnamingutils <https://gist.github.com/9fdc90234daf8d76c21e2fa0ee91efd0>
- imagemagick <https://gist.github.com/84c7e4114673ad7f24c9c37666f0cc4c>
- k3s <https://gist.github.com/9190827472cf30958a9ca6dc4cbf9900>
- keychain <https://gist.github.com/fafbabb4c4c72126c39f8ad873908080>
- libbladeRF <https://gist.github.com/a559756539aa18781479d1b50426028a>
- memo <https://gist.github.com/e7657a5fc6bac2610743fcf7c0bfa2ab>
- mousetweaks <https://gist.github.com/d6be6d3665bc8c6dbd4d481b22787620>
- nix-pin <https://gist.github.com/995b0ce346b359d09a5e12f271dfcbe5>
- nix-prefetch-git <https://gist.github.com/366ca0ae59ee66c82b42c5ca1067da78>
- openssh <https://gist.github.com/5099f47a9bccc00cac8ce29f4149d8b0>
- pantheon.elementary-icon-theme <https://gist.github.com/1d646f3c2e942bdde3df3ef8ad7bbe46>
- pantheon.granite <https://gist.github.com/06974a52cf8c9eb7cbc612b379b4c294>
- pass <https://gist.github.com/2a788067938ede7457d663523c8d1b2c>
- passExtensions.pass-import <https://gist.github.com/cc25a4feba55a8857034050b095af5e2>
- perl530Packages.NetSCP <https://gist.github.com/37825030d468b2db4786cf39ae31f031>
- perl530Packages.NetSSH <https://gist.github.com/99e40485f0518f418603a1b126007096>
- perl530Packages.ham <https://gist.github.com/8773f270d92b620d36f59dc7399890a7>
- perl532Packages.NetSCP <https://gist.github.com/0e4e3d7b90b90e2bee1cc73a22316703>
- perl532Packages.NetSFTPForeign <https://gist.github.com/a29493ab3716123fb306e35be57ad7bc>
- perl532Packages.NetSSH <https://gist.github.com/d30be52a8881725b52b8b6c39c69766b>
- pssh <https://gist.github.com/426f102337f6e6992adf5a840dc0e388>
- python27Packages.dulwich <https://gist.github.com/876199d90dc97d29c6a39b2f11ab8bf8>
- python27Packages.hg-git <https://gist.github.com/e823316ce3d2932af17057a870d519c4>
- python27Packages.lsi <https://gist.github.com/49751ffbfa8124fcceca0a901ff6aa90>
- python27Packages.nxt-python <https://gist.github.com/87881679832379a4409181f62d60f3bd>
- python27Packages.pytest-fixture-config <https://gist.github.com/43e5647d47890f8739ab8b77c23f72aa>
- python27Packages.pytest-shutil <https://gist.github.com/534f7741d11fa9e4d6512e9b19d68084>
- python27Packages.pytest-virtualenv <https://gist.github.com/22d65b77f090a483aec46e336e019108>
- python27Packages.sapi-python-client <https://gist.github.com/492e0e11fc07059200365aa442f0716c>
- python27Packages.setuptools-git <https://gist.github.com/f2db40af9b5c318b1dd7a6f1a91283ef>
- python37Packages.GitPython <https://gist.github.com/e796069732beb60986694dd35de41b68>
- python37Packages.cccolutils <https://gist.github.com/8b0bac61cf14cbbd64c0551a0e9747e3>
- python37Packages.dulwich <https://gist.github.com/a88ce1b24dd4949ea026a471a67545f6>
- python37Packages.pytest-fixture-config <https://gist.github.com/648c8c84ab9dd0290e0a5c8c96000ffc>
- python37Packages.pytest-shutil <https://gist.github.com/68e69573b07aa1c59aa6098bf3fb50e7>
- python37Packages.pytest-virtualenv <https://gist.github.com/8c2ad0bf50aa2a7137eea8d9e8cd96dd>
- python37Packages.setuptools-git <https://gist.github.com/e5b0e19586a01c8af114b51fcfbda564>
- python37Packages.towncrier <https://gist.github.com/59b5c5a4ab6d3a11dd8addd8157c0a54>
- python38Packages.GitPython <https://gist.github.com/fbc8e8cd16974b91b209d47d73e886cb>
- python38Packages.cccolutils <https://gist.github.com/36c05cf8520a1d438a0873bf4752c97a>
- python38Packages.dulwich <https://gist.github.com/fc6c9a73495422f767b11eaf0bebecaa>
- python38Packages.matrix-nio <https://gist.github.com/df906a0104ab103312a588185fb46579>
- python38Packages.opentimestamps <https://gist.github.com/d57147a403e9b07960d5055b805f6e2b>
- python38Packages.pytest-fixture-config <https://gist.github.com/7c17da2be00606febdd03aaf5c82a7d1>
- python38Packages.pytest-shutil <https://gist.github.com/506e868b5ce4790f5ed4682948308481>
- python38Packages.pytest-virtualenv <https://gist.github.com/b6d968eb37271ce13067900809ca7080>
- python38Packages.setuptools-git <https://gist.github.com/c2fce090aa18769281f8e4261d5e8399>
- python38Packages.towncrier <https://gist.github.com/c0484b38ace502a1de6079974dfacf27>
- r10k
- rdocker <https://gist.github.com/d7263cee851267099d6ff31cec26138a>
- rmount <https://gist.github.com/1f923a0185036345c6741683c5fc8d10>
- rofi
- rofi-unwrapped <https://gist.github.com/b71cf767cb2af73fcb5b22ed1507b617>
- rsnapshot <https://gist.github.com/72c913a210c697c46916dc1d1f86c4e2>
- sanoid <https://gist.github.com/841e6fd6a52e4c6d144d1096aa49af74>
- soapybladerf <https://gist.github.com/76d19f7b4d09297c60a7d5a09cf85b77>
- ssh-ident <https://gist.github.com/6dc5a5150a2f6bb097e49a25e40604c6>
- sshfs <https://gist.github.com/9318a3bf7d8aaa67061bacc9061a7d01> (sshfs-fuse)
- sshlatex <https://gist.github.com/6e98a4eeeec3bd166e837aea85c50536>
- sysprof <https://gist.github.com/d78efd538aa16196a68a33a57b1920ff>
- uchiwa
- weechatScripts.weechat-matrix <https://gist.github.com/c145d0f3ad901eae78746d966d9bdd22>
- xfce.exo <https://gist.github.com/60e17eea5314831faf73f3fd48b078f4>
- xfce.libxfce4ui <https://gist.github.com/84acb8d6054d2d91b38eac7286642f18> (xfce.libxfce4ui_gtk3)
- xfce.libxfce4util <https://gist.github.com/1b75cb5d9a1ff6a6c8b193d3c824daa2>
- xfce.xfce4-dev-tools <https://gist.github.com/a04a4e28649e2a5c8de2d6dd5cce422e> (xfce.xfce4_dev_tools)
- xfce.xfconf <https://gist.github.com/27200d56577440bce537a7ca79476fe6>
- xtitle <https://gist.github.com/46d2239747d6a9f4756655ccc030a66d>
- yadm <https://gist.github.com/5464c907bf99535634ffa3005717151e>

--------

Result of `nixpkgs-review pr 116431` at 86f8de44 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  127 packages marked as broken and skipped:

- Literate
- agdaPackages.iowa-stdlib
- appleseed
- autotrace
- backintime
- backintime-qt4
- bareos
- cargo-download
- cedille
- dgsh
- ...

  2265 packages skipped due to time constraints:

- Sylk
- _1password-gui
- abiword
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aeon
- aerc
- aesop
- afew
- agda (agdaPackages.agda)
- ...

  129 packages built successfully:

- autobuild <https://gist.github.com/0622732bb9d1b520166eb105e69466e1>
- automirror <https://gist.github.com/34222ce32aa635f66f6c14c3297f5c8c>
- backintime-common <https://gist.github.com/6f36be16a373b85a7ed4fd3a5feb1220>
- buildbot-worker <https://gist.github.com/49c28888305b581358a5e92844583945> (python38Packages.buildbot-worker)
- bundix <https://gist.github.com/1602045586130f46994d8c057ed0589f>
- cargo <https://gist.github.com/ab8d58e065edecbefef56f7e832db0be>
- colord <https://gist.github.com/ddecd4df466771ef87bfcebb926957f4>
- common-updater-scripts <https://gist.github.com/b760421d49662ea108f3673c1de0fda5>
- djvulibre <https://gist.github.com/538a3e92f56875e2006700ea1e4fae3f>
- electron_9 <https://gist.github.com/b08309c4617a31b637e2ffbe92d64617>
- fileshare <https://gist.github.com/221edbc49e23080ec54f7753672baabc>
- flutter (flutterPackages.stable)
- flutterPackages.beta
- flutterPackages.dev
- gcab <https://gist.github.com/07ea508bbd47054614e39214bd4931f2>
- gibo <https://gist.github.com/abd6b67382486f598ea41d1fd3026740>
- git <https://gist.github.com/a7a5603e5227672c9b324dde2ffbe0de> (gitAndTools.git)
- git-latexdiff <https://gist.github.com/9d216ec45ef894b1d720383c98861196>
- git-quick-stats <https://gist.github.com/4a0a7a569025e877169cff135df6fae4>
- git-secret <https://gist.github.com/27e9298876a6a75bd6cc9b2ddb27cdbd> (gitAndTools.git-secret)
- git-secrets <https://gist.github.com/45e21325b37090d303aae107567b49cd> (gitAndTools.git-secrets)
- gitAndTools.darcsToGit <https://gist.github.com/e1690ca91384fc87d0802fda954c179a> (gitAndTools.darcs-to-git)
- gitAndTools.diff-so-fancy <https://gist.github.com/2c1da00dbb4bdae16eae3e44c0bbf67a>
- gitAndTools.git-octopus <https://gist.github.com/c8c149fb1811996f2bcdfcda869d7b76>
- gitAndTools.git-open <https://gist.github.com/6f4480fb2e70da0ad49e06daa50a0416>
- gitAndTools.git-recent <https://gist.github.com/0f21fe9001d8c71c7b104d6a26839747>
- gitAndTools.git-reparent <https://gist.github.com/448d03d2bb4b1140aabd0a30b06372e9>
- gitAndTools.git-standup <https://gist.github.com/f711a0634bc1a3f242cc5f8aedf6f4a0>
- gitAndTools.git-subrepo <https://gist.github.com/dfaa6aac56115e85b87d42e4bff88510>
- gitAndTools.git-sync <https://gist.github.com/6a231f11c49feb3f9ad1def90514deb0>
- gitAndTools.git-test <https://gist.github.com/466938f05ca23f87934cfa60e058f22b>
- gitAndTools.gitflow <https://gist.github.com/53efc4b3d2965e45a5f50f1d22b40792>
- gitAndTools.topGit <https://gist.github.com/677f42818fcd1514d4841a20bb128480> (gitAndTools.top-git)
- transcrypt <https://gist.github.com/a23243b784855f509a267c52052178a5> (gitAndTools.transcrypt)
- gitRepo <https://gist.github.com/fb7c38956db914ff46ebdbb13eba8857>
- gitolite <https://gist.github.com/38620b0d0eae17721f2b8c847d6bc3d6>
- gitweb <https://gist.github.com/fe75956805434112b2d3d96acce1c0bc>
- gnome-icon-theme <https://gist.github.com/fd939e3819d71f1c6b635375df669ce5> (gnome2.gnome-icon-theme ,gnome2.gnome_icon_theme ,gnome2.gnomeicontheme)
- gvfs <https://gist.github.com/61ef841f267419bb5e3f6f2492fdc7cb> (gnome2.gvfs)
- gnome2.libgnomeprintui <https://gist.github.com/28c9055eaf111d8fb3129d8b1cd15a9e>
- gnome3.defaultIconTheme <https://gist.github.com/f6fca79d598ae68766d70d50ac602461> (gnome3.adwaita-icon-theme)
- libgnomekbd <https://gist.github.com/2b84efc4569880f0c11b5b0a1dc27e71> (gnome3.libgnomekbd)
- librsvg <https://gist.github.com/5a57fcaa843bd93abad885c68843530a> (gnome3.librsvg)
- gnome3.zenity <https://gist.github.com/95cb94428bc7df913718ac1d9e68362a>
- go2nix <https://gist.github.com/e67c17fb44093dd6e3ef5ec5f72eeaaf>
- gollum <https://gist.github.com/9649841f697e50c5a7b7a25ae466f163>
- ham <https://gist.github.com/d042db239ff977c5cd9e403552170bbf> (perl532Packages.ham)
- hss <https://gist.github.com/6be28e2dcb39d49a96a750c2d1528d11>
- iceshelf <https://gist.github.com/37044fcae47ddd2bebb81c84d39c5724>
- iconnamingutils <https://gist.github.com/e2affdf6efe7acc0cf52cbdd582840ec>
- imagemagick <https://gist.github.com/c2388b1e97cd3593b2b4311d2ff0dce0>
- jetbrains.datagrip <https://gist.github.com/dd47a15708e9863e96f61f87f4d36c06>
- jetbrains.phpstorm <https://gist.github.com/9df1700d9f314b7cd54dd5b364772b99>
- jetbrains.ruby-mine <https://gist.github.com/8dc6de2acc4b56a2a9b05f37ed915fcf>
- k3s <https://gist.github.com/10612c9391d82dbde45166c5f35d5a83>
- keychain <https://gist.github.com/6e94e4c6f8971a6265d42ec03c4c3a80>
- libbladeRF <https://gist.github.com/0f80f8bf59e0ffe7f6158410f0421a89>
- memo <https://gist.github.com/dd95a6f332694ef7c3d57975439076a1>
- mousetweaks <https://gist.github.com/e39d36b16248aa3fe6bf2067bca5bb27>
- nix-pin <https://gist.github.com/d66b51e68096ed42da3595f286941f87>
- nix-prefetch <https://gist.github.com/da6e015b1d1808e226f12329fce47ae0>
- nix-prefetch-git <https://gist.github.com/2610d31e99aca72abe4ccdec1fe9263b>
- nix-update <https://gist.github.com/9b6b8698ba3f62a0d30be2fc38a890c2>
- opengrok <https://gist.github.com/5c0ba4b98b43215ea9f8fc13c2ad1590>
- openssh <https://gist.github.com/fb87f715780f285140cf33247c8040c7>
- pantheon.elementary-icon-theme <https://gist.github.com/f88d948733cc4f4c960008fc21ce39ef>
- pantheon.granite <https://gist.github.com/5fa108954e95c43fe6a9c16b51d8673a>
- pass <https://gist.github.com/e8509211019cabc88437d8bca4679224>
- passExtensions.pass-import <https://gist.github.com/cca4c4c9294bf4bc33a94819b153cdc6>
- passff-host <https://gist.github.com/fcddfdd4a04009b40dec6a083468b6eb>
- perl530Packages.NetSCP <https://gist.github.com/c0999e9ffce35e303b5030de42e02b17>
- perl530Packages.NetSSH <https://gist.github.com/ff3072224ea884063fc57c9bcbd0e72c>
- perl530Packages.ham <https://gist.github.com/dbb088b8c205952e21407109cb1cd978>
- perl532Packages.NetSCP <https://gist.github.com/81268268ff4f355e31a7a8c000bcf97e>
- perl532Packages.NetSFTPForeign <https://gist.github.com/71b2ea2f34c5bcae55a7ffae2dec6dcb>
- perl532Packages.NetSSH <https://gist.github.com/1f369788d6adae3d6287077d6c63d048>
- pssh <https://gist.github.com/838c8d1ffc4bab2623cab0ac0df8bb42>
- python27Packages.lsi <https://gist.github.com/33f773a1c781fa753d1b4994cefbc2a5>
- python27Packages.nxt-python <https://gist.github.com/8c2b797bbc3bc083dbae029af196c68c>
- python27Packages.pytest-fixture-config <https://gist.github.com/8c6b6117f218cbc818557b8f5f565845>
- python27Packages.pytest-shutil <https://gist.github.com/e3b40813b0e31b31f0096b6b79c02873>
- python27Packages.pytest-virtualenv <https://gist.github.com/3843db947a6ba70107513ebcf66434e4>
- python27Packages.sapi-python-client <https://gist.github.com/05fe0936c709fd00ac42e2fc5668949a>
- python27Packages.setuptools-git <https://gist.github.com/02ed20efa5f949a23f3a0c29afec1325>
- python37Packages.GitPython <https://gist.github.com/3cc04b00de621036bcd9124f056dddd9>
- python37Packages.buildbot-worker <https://gist.github.com/63071b42bb13ec3e8a8d12e1dee49153>
- python37Packages.cccolutils <https://gist.github.com/e338123ca726266b18f9fd5467cde407>
- python37Packages.dulwich <https://gist.github.com/6f8bfa09e546667dff8aaf41fcaf35dd>
- python37Packages.pytest-fixture-config <https://gist.github.com/3faf3d3d250972c2bd11a9c17d628cc9>
- python37Packages.pytest-shutil <https://gist.github.com/0ccdc1ed63c24d6654f3b824c9a472bc>
- python37Packages.pytest-virtualenv <https://gist.github.com/8ceaba44e40288dd6b7ac6216f17486a>
- python37Packages.setuptools-git <https://gist.github.com/377096ba0742bb711a877e90f4760d86>
- python37Packages.setuptoolsTrial <https://gist.github.com/a3196f3929be9ccd45d1a79e4b9ee950>
- python37Packages.towncrier <https://gist.github.com/e6da9b12f2955c7ec3a528a6fc297f50>
- python38Packages.GitPython <https://gist.github.com/955bc0eb4e4962ff83d952da24734175>
- python38Packages.cccolutils <https://gist.github.com/a95136425716c1a34a36aba6f0e11a58>
- python38Packages.dulwich <https://gist.github.com/6eff59f7b8586a08856208baa5192c56>
- python38Packages.matrix-nio <https://gist.github.com/ea30a2b37f240105430dd1695a8e6c66>
- python38Packages.opentimestamps <https://gist.github.com/8497bd7a5bb555dcc671be4b384a528f>
- python38Packages.pytest-fixture-config <https://gist.github.com/f73bb0c7aaa377a1bf505b20ef53c5d6>
- python38Packages.pytest-shutil <https://gist.github.com/978c40bdec88e889d2a6526461706499>
- python38Packages.pytest-virtualenv <https://gist.github.com/7e8a117e77d024632ee11602a411384f>
- python38Packages.setuptools-git <https://gist.github.com/b64e41eb76047cc691e2efa9ddd1ee08>
- python38Packages.setuptoolsTrial <https://gist.github.com/94e39d52986970d0c5f5f5770dc2c09d>
- r10k
- rdocker <https://gist.github.com/8f1ae9a6334afc5c4ea991872cd78c2b>
- rmount <https://gist.github.com/4bba511bbfa89b783df6bcd524c85ea7>
- rofi
- rofi-unwrapped <https://gist.github.com/a7e5f2a880fb19f8153ab5185734ee5d>
- rsnapshot <https://gist.github.com/e943cfc8a01a798f5469ef73b0707dac>
- sanoid <https://gist.github.com/7b0bdc54611841f1e81c297d58783cdf>
- soapybladerf <https://gist.github.com/0e94bc6b0174573f6fcfdc9a523af954>
- ssh-ident <https://gist.github.com/171158d73a5b3c049934289a3562ac81>
- sshfs <https://gist.github.com/12e6c02ecc7dba667b757f74d4a6fb9d> (sshfs-fuse)
- sshlatex <https://gist.github.com/b56e08a2138aeac296492e15dc03f7d0>
- sysprof <https://gist.github.com/944e573e52765a4c154ee9d627ebcb41>
- uchiwa
- update-python-libraries <https://gist.github.com/dc2a146ec221377e6d73397a8f3d5005>
- vimPlugins.LanguageClient-neovim <https://gist.github.com/8159e6f99edc4f114d5ed0dac664e6ac>
- vimPlugins.vim-clap <https://gist.github.com/552b8500c831240ad2f2542bdba69d27>
- weechatScripts.weechat-matrix <https://gist.github.com/5ef7e8737b3433fa6294f335da330efc>
- wrapGAppsHook
- xfce.exo <https://gist.github.com/43f50175880dbf2ef5a3fdc19c807820>
- xfce.libxfce4ui <https://gist.github.com/cab13b10fac434c18ba195ef6336a619> (xfce.libxfce4ui_gtk3)
- xfce.libxfce4util <https://gist.github.com/6701844a8e81035178ecacbdf17fe9e4>
- xfce.xfce4-dev-tools <https://gist.github.com/adb74b840aa8746f2aec1338295c71aa> (xfce.xfce4_dev_tools)
- xfce.xfconf <https://gist.github.com/30855bd8eea55423877df35a25e9ee0e>
- xtitle <https://gist.github.com/c867d811baccc17406d7a219faeb60f9>
- yadm <https://gist.github.com/e611bb2a5cde3a3480392e16819d095d>
