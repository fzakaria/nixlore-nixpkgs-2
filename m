From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate to -fno-common
Date: Fri, 03 Jun 2022 17:20:28 +0000
Message-ID: <110571.c1146195685@nixpkgs.nixlore.dev>
In-Reply-To: <110571@nixpkgs.nixlore.dev>
References: <110571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110571#issuecomment-1146195685
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And we got first new failure! Collecting fresh failures from hydra runs:

Pending pull requests to review:
- [x] alarm-clock-applet: https://github.com/NixOS/nixpkgs/pull/177000
- [x] cdesktopenv: https://github.com/NixOS/nixpkgs/pull/176425
- [x] cernlib: https://github.com/NixOS/nixpkgs/pull/176427
- [x] coriander: https://github.com/NixOS/nixpkgs/pull/177088
- [x] coturn: https://github.com/NixOS/nixpkgs/pull/176428
- [x] crackxls: https://github.com/NixOS/nixpkgs/pull/176186
- [x] darwin.developer_cmds (darwin): https://github.com/NixOS/nixpkgs/pull/176389
- [x] darwin.dtrace (darwin): https://github.com/NixOS/nixpkgs/pull/176393
- [x] darwin.file_cmds (darwin): https://github.com/NixOS/nixpkgs/pull/176394
- [x] darwin.top (darwin): https://github.com/NixOS/nixpkgs/pull/176351
- [x] dieharder: https://github.com/NixOS/nixpkgs/pull/176429
- [x] dillo: https://github.com/NixOS/nixpkgs/pull/176434
- [x] eli: https://github.com/NixOS/nixpkgs/pull/176191
- [x] eresi: https://github.com/NixOS/nixpkgs/pull/176436
- [x] fbpanel: https://github.com/NixOS/nixpkgs/pull/176851
- [x] fluent-bit (darwin): https://github.com/NixOS/nixpkgs/pull/177147
- [x] fped: https://github.com/NixOS/nixpkgs/pull/176852
- [x] fpm2: https://github.com/NixOS/nixpkgs/pull/177287
- [x] galculator: https://github.com/NixOS/nixpkgs/pull/176577
- [x] garden-of-coloured-lights: https://github.com/NixOS/nixpkgs/pull/177089
- [x] gargoyle: https://github.com/NixOS/nixpkgs/pull/176587
- [x] gcl: https://github.com/NixOS/nixpkgs/pull/176855
- [x] gcolor2: https://github.com/NixOS/nixpkgs/pull/176264
- [x] geda: https://github.com/NixOS/nixpkgs/pull/176437
- [x] gimpPlugins.lqrPlugin: https://github.com/NixOS/nixpkgs/pull/176939
- [x] gimpPlugins.waveletSharpen: https://github.com/NixOS/nixpkgs/pull/176940
- [x] gmtp: https://github.com/NixOS/nixpkgs/pull/177090
- [x] gnaural: https://github.com/NixOS/nixpkgs/pull/176440
- [x] gnome_mplayer: https://github.com/NixOS/nixpkgs/pull/177091
- [x] gnome.nautilus-python: https://github.com/NixOS/nixpkgs/pull/177290
- [x] gnome.vinagre: https://github.com/NixOS/nixpkgs/pull/177005
- [x] gpredict: https://github.com/NixOS/nixpkgs/pull/176861
- [x] gravit: https://github.com/NixOS/nixpkgs/pull/176192
- [x] gtklp: https://github.com/NixOS/nixpkgs/pull/176266
- [x] haskellPackages.lvmrun: https://github.com/NixOS/nixpkgs/pull/177276
  - [x] ~~upstream fix: https://github.com/Helium4Haskell/lvm/pull/4~~
- [x] ifm: https://github.com/NixOS/nixpkgs/pull/176588
- [x] industrializer: https://github.com/NixOS/nixpkgs/pull/176442
- [x] junkie: https://github.com/NixOS/nixpkgs/pull/176195
- [x] klystrack: https://github.com/NixOS/nixpkgs/pull/176863
- [x] libagar_test: https://github.com/NixOS/nixpkgs/pull/176444
- [x] libipfix: https://github.com/NixOS/nixpkgs/pull/176137
- [x] lilo: https://github.com/NixOS/nixpkgs/pull/176446
- [x] linuxPackages_hardkernel_latest.usbip: https://github.com/NixOS/nixpkgs/pull/176199
- [x] lsof (darwin): https://github.com/NixOS/nixpkgs/pull/177141
- [x] macopix: https://github.com/NixOS/nixpkgs/pull/176590
- [x] megaglest: https://github.com/NixOS/nixpkgs/pull/176938
- [x] mimic: https://github.com/NixOS/nixpkgs/pull/176197
- [x] mmixware: https://github.com/NixOS/nixpkgs/pull/176267
- [x] neverball: https://github.com/NixOS/nixpkgs/pull/177094
- [x] offrss: https://github.com/NixOS/nixpkgs/pull/176592
- [x] oroborus: https://github.com/NixOS/nixpkgs/pull/176448
- [x] percona-xtrabackup_2_4: https://github.com/NixOS/nixpkgs/pull/176453
- [x] python3Packages.vmprof: https://github.com/NixOS/nixpkgs/pull/176596
- [x] reaverwps: https://github.com/NixOS/nixpkgs/pull/176450
- [x] retroarchBare (darwin): https://github.com/NixOS/nixpkgs/pull/177146
- [x] roccat-tools: https://github.com/NixOS/nixpkgs/pull/176455
- [x] rocksndiamonds: https://github.com/NixOS/nixpkgs/pull/177095
- [x] spaceFM: https://github.com/NixOS/nixpkgs/pull/177098
- [x] sketchybar (darwin): https://github.com/NixOS/nixpkgs/pull/177829
- [x] speech-tools: https://github.com/NixOS/nixpkgs/pull/176457
- [x] squeak: https://github.com/NixOS/nixpkgs/pull/177099
- [x] trinity: https://github.com/NixOS/nixpkgs/pull/176459
- [x] tvheadend: https://github.com/NixOS/nixpkgs/pull/177100
- [x] uae: https://github.com/NixOS/nixpkgs/pull/176460
- [x] xboard: https://github.com/NixOS/nixpkgs/pull/176400
- [x] xorg.xf86videoxgi: https://github.com/NixOS/nixpkgs/pull/177101
- [x] yersinia: https://github.com/NixOS/nixpkgs/pull/176461
- [x] zsnes: https://github.com/NixOS/nixpkgs/pull/176340
