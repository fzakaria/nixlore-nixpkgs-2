From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerc, asuka, scdoc, wev, wlsunset, wshowkeys: use fetchFromSourceHut
Date: Sat, 13 Mar 2021 12:06:24 +0000
Message-ID: <116178.c798254668@nixpkgs.nixlore.dev>
In-Reply-To: <116178@nixpkgs.nixlore.dev>
References: <116178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116178#issuecomment-798254668
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116178` at a0e35869 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- zoxide

  1 package failed to build (new failures):

- vala-language-server <https://gist.github.com/5b5ad788362b3ba00aace4db8c68da57>

  42 packages built successfully:

- aerc <https://gist.github.com/4fb8521eba217c1764e6ff777831c852>
- alpine-make-vm-image <https://gist.github.com/839a0b815a85bd25ec198d54bc8675bc>
- apk-tools <https://gist.github.com/69936b7f738579a0a3636d3fe21f2a7e>
- asuka <https://gist.github.com/fc525f8dce59f0eb34709bed91c386c0>
- bat-extras.prettybat <https://gist.github.com/d01bc20b0982fd378f142479ea635eb5>
- cage <https://gist.github.com/706408592f37e7d0a576788a432c3441>
- cagebreak <https://gist.github.com/e284948e85cc94bfc147d086f874b211>
- fcft <https://gist.github.com/5d2975d9776489e82c7368c984c2f35a>
- foot <https://gist.github.com/4e28f10eeb5cd3fa0249781aced4d33f>
- fuzzel <https://gist.github.com/8aec4b173e6c758d329754fdbbbf7d9d>
- grim <https://gist.github.com/8133371fcae261f5d7b102dcccb76f8f>
- kanshi <https://gist.github.com/972b109fc732130f47e0583325cf8cff>
- lavalauncher <https://gist.github.com/7954eb4fe8a6ac7da59af2f01adce9f1>
- mako <https://gist.github.com/bd72ef85ef5639e9bf1fac8f84e020ff>
- mpris-scrobbler <https://gist.github.com/4c81eb30c78f2ffc4189e5ceaa93cea3>
- nwg-launchers <https://gist.github.com/e2ff68b52569ff13ddbc4243a083542f>
- python38Packages.loo-py <https://gist.github.com/0354d54fa0b38033515aa5d701de5ef9>
- python39Packages.loo-py <https://gist.github.com/baa56a881dcefabb682d8456f4832689>
- scdoc <https://gist.github.com/2cafceb78125a07e55d818d813251cfa>
- shfmt <https://gist.github.com/7fc433ffb8e3b548cf024e6adcb038f2>
- slurp <https://gist.github.com/c1180dbf20207992f9ecf0ce75666313>
- swappy <https://gist.github.com/f2a105251399a8fdda37fd08b8b7745c>
- sway <https://gist.github.com/4a93cc31c914200b2b5a4d5bac54c820>
- sway-contrib.grimshot <https://gist.github.com/740b8170ae9a03a1b9cde8fda6c506b8>
- sway-unwrapped <https://gist.github.com/b958d7087fcfb91e12e093767c0cf232>
- swaybg <https://gist.github.com/3104ffcc697dc7c91b85a861a553901c>
- swayidle <https://gist.github.com/193c1995c0f7a28b4d68cb0df127a71f>
- swaylock <https://gist.github.com/c39fee49989d1cda646a3497c354fe2c>
- swaylock-effects <https://gist.github.com/ea95e1f1af90f347c8e4bf6ef5f3b9a0>
- swaylock-fancy <https://gist.github.com/32a6170d99380d20ec455d4204058f64>
- waybar <https://gist.github.com/f9829b462687e9f7b9c4c86d66f700df>
- waypipe <https://gist.github.com/b475b8cbb7e9e9e41d8991c2eb4e47c1>
- wayvnc <https://gist.github.com/e53302ba71613d395f1e336c454f8694>
- wbg <https://gist.github.com/e23548a02e1cd09eb0a0bce3648ac61b>
- wev <https://gist.github.com/20f1f9e4700ec006990dd658ecac8fee>
- wf-recorder <https://gist.github.com/60f0cc121cf246a1f559ace5385e534b>
- wio <https://gist.github.com/69bd0e70ff8397dcf541c38eaf9804e6>
- wlogout <https://gist.github.com/efe77a5d7c93ce00ffe553825fcd9a62>
- wlsunset <https://gist.github.com/3f61ee31b5adc45d160c43707071bc90>
- wob <https://gist.github.com/fc9c8d5adb41eacccef88a7c7090a936>
- wshowkeys <https://gist.github.com/7ebac6d0287d0ee336bb55b8d59d2bae>
- yambar <https://gist.github.com/373110efc1e58507fe209deb00dc3b89>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/mailreaders/aerc/default.nix:28:5:
```
   |
28 |     ./runtime-sharedir.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 116178` at a0e35869 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  44 packages built successfully:

- aerc <https://gist.github.com/426a94f4e2f8050d82baf1b0eca16ffd>
- alpine-make-vm-image <https://gist.github.com/3fd73c47861b2c5eb42048376a64316c>
- apk-tools <https://gist.github.com/571c75395870e4fd2b87c7293e71c30e>
- asuka <https://gist.github.com/17a34cb75c6b0ed3a8b8788a5bc8d798>
- bat-extras.prettybat <https://gist.github.com/ca5bd92c499e6ea7fec64fb318e282ea>
- cage <https://gist.github.com/cd85c7c3c753ffe33aae99b4fa10a970>
- cagebreak <https://gist.github.com/c16739938a8934339db4efa4a5221ed1>
- fcft <https://gist.github.com/0e6df00dec191c90a7a615a5197d49fb>
- foot <https://gist.github.com/6ff11ba1c277101ab8fef5c1d20c0a9d>
- fuzzel <https://gist.github.com/69a6538c02861dcc589218a7adb3cb86>
- grim <https://gist.github.com/dd5a9e5c260beb6a3186607b64391143>
- kanshi <https://gist.github.com/bd0495e5162ee8b51a345c4bf9cfc0bf>
- lavalauncher <https://gist.github.com/3d6f8844423a83cbb0ad96dea6bd2683>
- mako <https://gist.github.com/8980ebf47859a800eb775e054343e6d2>
- mpris-scrobbler <https://gist.github.com/ebaf9284ae4dabf4553eba4c5fbe0602>
- nwg-launchers <https://gist.github.com/644b83564c494af050352d42ce251bad>
- python38Packages.loo-py <https://gist.github.com/b8274e0f1c0eb74e517411f2558d0285>
- python39Packages.loo-py <https://gist.github.com/71d8df84469ab53ff061427712cca16c>
- scdoc <https://gist.github.com/4177e4c14b745506675525af042ccc60>
- shfmt <https://gist.github.com/6de06278faa45aaffe87d4b500f983b9>
- slurp <https://gist.github.com/5752b46d5687c8ae04ba898c0af5d659>
- swappy <https://gist.github.com/806f1314254c05cada7922295bc12ce5>
- sway <https://gist.github.com/8c27f5b2f120ebf0639a4626e3f3c7a8>
- sway-contrib.grimshot <https://gist.github.com/1a0ab5820c19108609dd6e76c2cf8823>
- sway-unwrapped <https://gist.github.com/49f95188089e67ae607cd179221d44c2>
- swaybg <https://gist.github.com/089062bee1114e293d8d936c08212ae6>
- swayidle <https://gist.github.com/99bd096b3287460b9f3aaaaa6e15e757>
- swaylock <https://gist.github.com/75abe5bc2f04101c908327c8e65eaee4>
- swaylock-effects <https://gist.github.com/7a38eb9c490dbd4961e991530b473093>
- swaylock-fancy <https://gist.github.com/d2fc2d28f239bcbd5c22605721748b6b>
- vala-language-server <https://gist.github.com/70d3e7ec415d9cfcc9c395bf84470730>
- waybar <https://gist.github.com/7048e7671519760665c0a552036dac4d>
- waypipe <https://gist.github.com/fe4939561f18a3d22c07556d661d751e>
- wayvnc <https://gist.github.com/3a745b46d7ad380e4e85aa5b96dd9d13>
- wbg <https://gist.github.com/42a92137dca71872cebb16ff71e32387>
- wev <https://gist.github.com/296eb86c8c5b7d6705c1eb220708cfc6>
- wf-recorder <https://gist.github.com/c2273f0a9028bb52b7eda64345c5584b>
- wio <https://gist.github.com/f92f1fa4b60ca5303d82edfc7acb4543>
- wlogout <https://gist.github.com/e360128ff59cc38e613ad2227510bdc7>
- wlsunset <https://gist.github.com/1cd71374c38ceae5727a71e611ef4395>
- wob <https://gist.github.com/bed83cc023b2d8add92f2dbafc97fc14>
- wshowkeys <https://gist.github.com/ce3903400191ae65c2d00f0000a48a49>
- yambar <https://gist.github.com/cd3154f7a6b32b53848c181eeba9fe0a>
- zoxide <https://gist.github.com/d95a40472a1540751db7078ed32d2580>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/mailreaders/aerc/default.nix:28:5:
```
   |
28 |     ./runtime-sharedir.patch
   |     ^
```
