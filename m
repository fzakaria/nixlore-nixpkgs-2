From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhandy: 1.0.3 -> 1.2.0
Date: Sat, 13 Mar 2021 15:16:25 +0000
Message-ID: <116200.c798495079@nixpkgs.nixlore.dev>
In-Reply-To: <116200@nixpkgs.nixlore.dev>
References: <116200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116200#issuecomment-798495079
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116200` at 00286f1b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  34 packages built successfully:

- adapta-gtk-theme <https://gist.github.com/330c5e20923732d44dbc3df56c35e4c8>
- apostrophe <https://gist.github.com/8530428b6199d9008481e7c7857bd5e3>
- caerbannog <https://gist.github.com/097f1a2b88231aae882fce4846631d2a>
- calls <https://gist.github.com/c484fe6e5ca03e88857025c5c26155f3>
- chrome-gnome-shell <https://gist.github.com/e81f52c41b493bc5c5bce3eaec0778f5>
- epiphany <https://gist.github.com/6f20824272359c41ce4ec1d4306038d8> (gnome3.epiphany)
- feeds <https://gist.github.com/c76a4c1815088495a4327a12e57f8bc7>
- gnome-passwordsafe <https://gist.github.com/4b0917fd7a00428fe5e5fb0774c7b5e9>
- gnome-tour <https://gist.github.com/a53382f5c0436d6c1bfae23ed8e9bd07>
- gnome-usage <https://gist.github.com/bd5269b977eaeb1db91b7359f1840cc6> (gnome3.gnome-usage)
- gnome3.geary <https://gist.github.com/95d4f3363b6802f569b0989a25a54950>
- gnome3.gnome-calendar <https://gist.github.com/f7321061fe0876fea1a6fd9fae6ff067>
- gnome3.gnome-clocks <https://gist.github.com/22ebe8982dc01dfc856db05cf378d215>
- gnome3.gnome-contacts <https://gist.github.com/8986783887d25b0900eba911504fb46f>
- gnome3.gnome-control-center <https://gist.github.com/1a7b291941f7410e53271c8ca63c95a2> (gnome3.gnome_control_center)
- gnome3.gnome-initial-setup <https://gist.github.com/5bbee4614c403d6872851981a72b779d>
- gnome3.gnome-maps <https://gist.github.com/770cdb35aeaf9620f8b94e71c0d58203>
- gnome3.gnome-screenshot <https://gist.github.com/1aa721ac5cbe4a830533dfca4fb0c33e>
- gnome3.gnome-session <https://gist.github.com/53bd6ac5e9089c9e5e31d23f7ded2cea> (gnome3.gnome_session)
- gnome3.gnome-shell <https://gist.github.com/f6d0dd5e9eeabecfe1601d240ad08681> (gnome3.gnome_shell)
- gnome3.gnome-sound-recorder <https://gist.github.com/e401d1bbba6a751ce06811a63a9c9db1>
- gnome3.gnome-terminal <https://gist.github.com/0d875fcb9cc9f03cfb514c20b939311b> (gnome3.gnome_terminal)
- gnome3.gnome-tweaks <https://gist.github.com/b0070dc2be2c706e4f636b927422ea85> (gnome3.gnome-tweak-tool)
- gnome3.pomodoro <https://gist.github.com/8d0c8669c2d98a7a09db1a53dc89c44b>
- gnome3.seahorse <https://gist.github.com/204e8f5d7e39e533f32dbc59affe1d45>
- gnomeExtensions.easyScreenCast <https://gist.github.com/40b9273b967d0bde2082d7c36b366b97>
- gnomeExtensions.gsconnect <https://gist.github.com/9ce3992d0440af56e2ba53234146a763>
- libhandy <https://gist.github.com/641150dd4121e6037b42bc4969e95931>
- lollypop <https://gist.github.com/f1272c29fd47727b0478fecb7ae22742>
- pantheon.elementary-greeter <https://gist.github.com/2c451914d8c9c152371df91d6bfa7b2d>
- pantheon.elementary-onboarding <https://gist.github.com/13ce21cdeaf0815c35b1910c2da906a0>
- pantheon.elementary-session-settings <https://gist.github.com/831d3960ef872e0f5d51c0b1be88ff16>
- pantheon.wingpanel-applications-menu <https://gist.github.com/d175913592d73a659a1f69656a29af5e>
- pantheon.wingpanel-with-indicators <https://gist.github.com/76a217fc81df1f3e4a2f85ec160305fe>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/libraries/libhandy/default.nix:73:3:
```
   |
73 |   checkPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 116200` at 00286f1b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  38 packages built successfully:

- adapta-gtk-theme <https://gist.github.com/c97388e7c0100e7eeb891830d4b1068e>
- apostrophe <https://gist.github.com/24804e36e26f06a0c08cd04d6cc29848>
- caerbannog <https://gist.github.com/c37915b0d567543329518a5bf2a717e4>
- calls <https://gist.github.com/3409495c3707678d874cd6151e03942a>
- chrome-gnome-shell <https://gist.github.com/8e9ff041e73b7410025db435c2df9321>
- epiphany <https://gist.github.com/652a481d0bf2346faac69e0cbe47f577> (gnome3.epiphany)
- feeds <https://gist.github.com/3256ed6ca99b1704c0eda970b5667ef9>
- gnome-passwordsafe <https://gist.github.com/4148e6a335f13a4e546fe4c9d5ed576b>
- gnome-tour <https://gist.github.com/029806aaf52db8aedbdf44f344e82ed2>
- gnome-usage <https://gist.github.com/83ea278405a025946800e7560784c75a> (gnome3.gnome-usage)
- gnome3.geary <https://gist.github.com/1ff414a8c74918ec27bd0ff96931ad66>
- gnome3.gnome-calendar <https://gist.github.com/ad85fee1d541fdf9836a74dbe3c21f2e>
- gnome3.gnome-clocks <https://gist.github.com/6c4db796cca92a4f52fd25717d1000d9>
- gnome3.gnome-contacts <https://gist.github.com/cb14065f39f812a83a0b626265ca7c13>
- gnome3.gnome-control-center <https://gist.github.com/caa1a106ef51832a5b5215a5342621f0> (gnome3.gnome_control_center)
- gnome3.gnome-initial-setup <https://gist.github.com/f4d28459d3153423703f9ffddff63970>
- gnome3.gnome-maps <https://gist.github.com/24d631b5f004318b88f2d2267a3fbf6b>
- gnome3.gnome-screenshot <https://gist.github.com/f52518b167bd37a3c19695d20adb5237>
- gnome3.gnome-session <https://gist.github.com/62e8a0ee2d6253fffa032245e619efed> (gnome3.gnome_session)
- gnome3.gnome-shell <https://gist.github.com/ce4eddd1c338f3c0b912d0a8d02b41f6> (gnome3.gnome_shell)
- gnome3.gnome-sound-recorder <https://gist.github.com/8512b0c9a3c194786e2a737f34ad3e16>
- gnome3.gnome-terminal <https://gist.github.com/57a597e62dd8854431286995b9715327> (gnome3.gnome_terminal)
- gnome3.gnome-tweaks <https://gist.github.com/643eb298445e1ccdc1dcbcbb4cd98b69> (gnome3.gnome-tweak-tool)
- gnome3.pomodoro <https://gist.github.com/1287679eb22e3c9cbc87ed69e451627d>
- gnome3.seahorse <https://gist.github.com/b23afa79c14f4c63ef058420ac061f65>
- gnomeExtensions.easyScreenCast <https://gist.github.com/c253f10ac3d16228d924442a2ed295f4>
- gnomeExtensions.gsconnect <https://gist.github.com/1a455e52125825568626da7c4751e63f>
- gnomeExtensions.night-theme-switcher <https://gist.github.com/c0367719c3afa8fe8fb1c6b3b3c8df7d>
- libhandy <https://gist.github.com/3a0bd84c4c8cd1fb2ed2e7d0156fdf60>
- lollypop <https://gist.github.com/fa44d8f9d42f2404678e5cf6ff3f16c9>
- newsflash <https://gist.github.com/57b63ceada5d5e320d051a0db266b28c>
- pantheon.elementary-greeter <https://gist.github.com/2086542fe88ff05886f557a91ec4707a>
- pantheon.elementary-gsettings-schemas <https://gist.github.com/257d49510c52d4a480c435533a2e75a8>
- pantheon.elementary-onboarding <https://gist.github.com/e769579ad9aeec1cefa88f45c8d36441>
- pantheon.elementary-session-settings <https://gist.github.com/d50385c682be152602b460ebfb8b3710>
- pantheon.wingpanel-applications-menu <https://gist.github.com/7f4a8eba2f9109596fd58cb2e1a0f247>
- pantheon.wingpanel-with-indicators <https://gist.github.com/aa61f6f0dc0cf19a5059144d7dbe910d>
- tootle <https://gist.github.com/56c5bd41dd1e8f5de3aff09d7067da93>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/libraries/libhandy/default.nix:73:3:
```
   |
73 |   checkPhase = ''
   |   ^
```
