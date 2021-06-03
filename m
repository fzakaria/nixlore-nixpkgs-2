From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gupnp: apply the patch for CVE-2021-33516
Date: Thu, 03 Jun 2021 21:44:37 +0000
Message-ID: <125569.c854201460@nixpkgs.nixlore.dev>
In-Reply-To: <125569@nixpkgs.nixlore.dev>
References: <125569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125569#issuecomment-854201460
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125569` at fb5a9ad8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- odpdown
- termplay
- yaxg

  14 packages failed to build:

- dleyna-connector-dbus <https://gist.github.com/9331d98a6e44a9299efd4289df4e4384>
- dleyna-core <https://gist.github.com/9d40cdfc6d9ec4c0951ffc78121ddd08>
- dleyna-renderer <https://gist.github.com/64ebb93a445c2de7cd6f68b2a15e1404>
- dleyna-server <https://gist.github.com/9745f5ae89f3e879f59811aa38668d0c>
- farstream <https://gist.github.com/e45373de0fac08e3aefc4c7e5aa9f492>
- gajim <https://gist.github.com/1e2c4fad9b3e5cd11e9c6bea4b2f3aef>
- gnome.rygel <https://gist.github.com/019556fb87c1434446aab11c8e18384e>
- gst_all_1.gst-editing-services <https://gist.github.com/aadc6efc512b7a61f41dbfc70e9026b2>
- gst_all_1.gst-plugins-bad <https://gist.github.com/3d31518e5f841f903fe2efb53a331317>
- gupnp-igd <https://gist.github.com/1abbfa4ec6395f0b19a68f6f5b1e1f60>
- gupnp-tools <https://gist.github.com/56a2649c193c17821202a0b4152ec58d>
- libnice <https://gist.github.com/a2956df5bb0c6ea10cb8be5a6a221762>
- mate.caja-extensions <https://gist.github.com/7ed5f3d9a5242e1cc4e4827b376cd3cc>
- mate.caja-with-extensions <https://gist.github.com/406c6b81c850bcc43fc5e444ffc82736>

  339 packages skipped due to time constraints:

- adapta-gtk-theme
- almanah
- apostrophe
- aravis
- areca
- astroid
- audio-recorder
- authenticator
- aws-workspaces
- azureus
- ...

  1 package built successfully:

- gupnp

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/gupnp/default.nix:68:3:
```
   |
68 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 125569` at fb5a9ad8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- gtkd
- odpdown
- pulseeffects-legacy
- pulseeffects-pw
- termplay
- tilix
- yaxg

  95 packages failed to build:

- audio-recorder <https://gist.github.com/74ae5ba6d3cf2de2d26928145b13000f>
- baresip <https://gist.github.com/6b5bc801ecc1e9f2568b70097610e2eb>
- brasero <https://gist.github.com/c7c980a1158c032c2cb8c23feb04368c>
- brasero-original <https://gist.github.com/48832bf090b4f2e7c326360b64cea376>
- byzanz <https://gist.github.com/b97181d251f32fd642b7c60d2f8d9c74>
- dleyna-connector-dbus <https://gist.github.com/850eecf1e8dd8c50244e5935123b4b99>
- dleyna-core <https://gist.github.com/b11efde6318d09d32c444bdc03f80ccc>
- dleyna-renderer <https://gist.github.com/f7ff4bd8fb47814c92e24b6fd6f239ab>
- dleyna-server <https://gist.github.com/027e05dccc0548ccbf95a951ce69e03d>
- enlightenment.rage <https://gist.github.com/bfed9a544efa690b090ce72fc9e4918f>
- evince <https://gist.github.com/2665cdca6a6df75328dccf7008ad173c> (gnome.evince)
- farstream <https://gist.github.com/ece0bf7574153206c3621db5d82111ec>
- fcitx5-gtk <https://gist.github.com/5cda4560db26e472241fcec3c75931d7>
- fcitx5-with-addons <https://gist.github.com/78c9be5184b350433f014ea25a82e1be>
- gajim <https://gist.github.com/838e7395cefc6a2f996957aac5ebbec3>
- gcompris <https://gist.github.com/ded9c4464e4d55e99a4af0bc8bf84c9c>
- gmrender-resurrect <https://gist.github.com/954372885edee5a2b571bd9407d8cfa8>
- gnome-network-displays <https://gist.github.com/231d76ae4d9819862086bd9e68a90caf>
- gnome.gnome-chess <https://gist.github.com/9b2e2ed92b14e071b51c9e329e1f1ccd>
- gnome.gnome-sound-recorder <https://gist.github.com/6d112e7218d48184f3cf88210dab5151>
- gscrabble <https://gist.github.com/78a958619d641c5612da42ec2cf8604a>
- gst_all_1.gst-editing-services <https://gist.github.com/1779200c68f107e88d47ac37f6528a85>
- gst_all_1.gst-plugins-bad <https://gist.github.com/c9ce600fb3d186dad162211253cf98d4>
- gst_all_1.gst-rtsp-server <https://gist.github.com/61a5f0e87cecc9cf4dac2707db8905e9>
- gst_all_1.gst-vaapi <https://gist.github.com/7dc03b2e38880b8e2e710ca047f7482e>
- gtk4 <https://gist.github.com/f6346742651bb4ec19988b78cec65142>
- gupnp-igd <https://gist.github.com/d9a48070b574fa3171fd3e21e7cc1c4c>
- gupnp-tools <https://gist.github.com/417d45a334799c7255d74c5fa46859f7>
- helvum <https://gist.github.com/fccecfa5f59c7db87e925ddedaa44660>
- ib-controller <https://gist.github.com/44cd7eaefc397cdd59a261a0f67b2389>
- kooha <https://gist.github.com/ecb5d59cdb6f8ab42f8f2ad9acaabcb7>
- libadwaita <https://gist.github.com/be9897da10e4187199cd2209599e7882>
- libnice <https://gist.github.com/99feab38922ea8a035edbc8325b1bb52>
- libsForQt5.dragon <https://gist.github.com/bda69e4c779fbad2e3dc04f855ea92d4> (libsForQt515.dragon ,plasma5Packages.dragon)
- libsForQt5.kamoso <https://gist.github.com/076508f2e7c38bf484a57fe7b408be7e> (libsForQt515.kamoso ,plasma5Packages.kamoso)
- libsForQt5.phonon-backend-gstreamer <https://gist.github.com/f87721ee39abef8342d0d0971e130f9c> (libsForQt515.phonon-backend-gstreamer ,plasma5Packages.phonon-backend-gstreamer)
- libsForQt512.phonon-backend-gstreamer <https://gist.github.com/f32aa218ad2c26c5883f61b44792a7f0>
- libsForQt514.kamoso <https://gist.github.com/6644a805527f82e824ebe864bd38ebcd>
- libsForQt514.phonon-backend-gstreamer <https://gist.github.com/fb596a00f994797cc9c5ede48ae82cfa>
- lollypop <https://gist.github.com/237841adefeb3454409eb3cbcc2c8ce0>
- mailnag <https://gist.github.com/0f539961f3b1c9811b27fc1be1dbe62e>
- mate.caja-extensions <https://gist.github.com/caff3114fddd9ff7459c0f2819a8d771>
- megapixels <https://gist.github.com/682de8538d58cf306fce6ae2e4cbefdf>
- mopidy-iris <https://gist.github.com/5d194a720b09aa614a46de1edeac0a1b>
- mopidy-local <https://gist.github.com/c47f128ff8f15c2482872b08eeee53b4>
- mopidy-mopify <https://gist.github.com/324fd1eb53e2968ea889da08912a6efe>
- mopidy-mpd <https://gist.github.com/1a3ef3461fb7ad10fddbb9d1663c4065>
- mopidy-mpris <https://gist.github.com/7e9e90252615590e22be56c99b7f582a>
- mopidy-musicbox-webclient <https://gist.github.com/1f06f3d559478ed1050c358d6eea7a6f>
- mopidy-podcast <https://gist.github.com/5784fac3e4cd7ca77bbf7d677e15bc42>
- mopidy-scrobbler <https://gist.github.com/990156d94d4e44f6a6a7e0d35b63747e>
- mopidy-somafm <https://gist.github.com/b50d029f7e49b0aa993a0e00629fdcd9>
- mopidy-soundcloud <https://gist.github.com/1df894a7e06f2cbfe71901bd58b62e05>
- mopidy-subidy <https://gist.github.com/d29d5045e58f574caf4bba8fa038e7d0>
- mopidy-tunein <https://gist.github.com/fc14065ed2b54dfd8fe7a7508784c14a>
- mopidy-youtube <https://gist.github.com/189c566b324729f438d8cc8dbef13212>
- mousai <https://gist.github.com/91ebcde43636871eca1d405d4d65d7ee>
- notejot <https://gist.github.com/090437b90a28e9d6b85eac238024ab35>
- pantheon.elementary-camera <https://gist.github.com/d5c4ad27acb2f6c8cace26a77dc3e63c>
- pantheon.elementary-videos <https://gist.github.com/ba0eb0d17f42f036659ed6149f4c86a7>
- parlatype <https://gist.github.com/1a40e1c0349a5edac3687221969f4988>
- picard <https://gist.github.com/7df16db069508282c7e65e6489a551d4>
- pidgin <https://gist.github.com/dbdb0a67550cd9820135e2fa2b4ea23d>
- pidgin-carbons <https://gist.github.com/4f92cce9fba66619c7cd338a7ca06439>
- pidgin-latex <https://gist.github.com/dcdc32a72e3b3e5ea2fbe209bf8de660>
- pidgin-mra <https://gist.github.com/be6b7f067cda4ad34708d5a065302a7c>
- pidgin-msn-pecan <https://gist.github.com/84c12f9e21a03e2ea24eaa509a4576ac>
- pidgin-opensteamworks <https://gist.github.com/6bd8e9db84adaa200d510646c5ed61ed>
- pidgin-osd <https://gist.github.com/5d47b33490c403e1fa5c361b8999e91b>
- pidgin-otr <https://gist.github.com/5f52f678c7afc42e5a2f405962c2e958>
- pidgin-sipe <https://gist.github.com/d3b31f6be426ddda50d1d416d975ccb0>
- pidgin-skypeweb <https://gist.github.com/88da68f0a299f68e83e105b8de9de4d9>
- pidgin-window-merge <https://gist.github.com/bce9158bc2d5b7b4691b90054a63a399>
- pidgin-xmpp-receipts <https://gist.github.com/3fb291e12541c6e086f360bab71ddb18>
- pithos <https://gist.github.com/f048e153a7e5d71ac2fd9994a026fe4d>
- pitivi <https://gist.github.com/5b877cf2da22053d200522f04f439cf3>
- purple-discord <https://gist.github.com/8064182bd3cb300d264c480d47c1f709>
- purple-facebook <https://gist.github.com/7c1d2011370614911b6024e879db1d42>
- purple-hangouts <https://gist.github.com/595c46655ebb54d0d593dbacdf2a0243>
- purple-lurch <https://gist.github.com/b73905c5a227008e2734df2d364f393f>
- purple-matrix <https://gist.github.com/0933ae96872491eaa30fc206569e2eff>
- purple-slack <https://gist.github.com/272a854b4e2110fa6dcfb41f2127647a>
- purple-vk-plugin <https://gist.github.com/481fc958dc35647eca3c21f80996ef59>
- purple-xmpp-http-upload <https://gist.github.com/c5ff08592cb509ba02584dd72be263a0>
- qt-video-wlr <https://gist.github.com/0b596777708ec187f6ed6ee08789abef>
- qutebrowser <https://gist.github.com/c58a7ec7fa4bb03454d0c62acb0f6545>
- recapp <https://gist.github.com/196a328ef939adc01011546712d3d801>
- run-scaled <https://gist.github.com/f8f1ee7a41f4bef1750fcc6d42760892>
- skype4pidgin <https://gist.github.com/114155a917d28a93a37a959b1f692ca3>
- sound-juicer <https://gist.github.com/89d1b65771376b8378a357dc45999376>
- telepathy-farstream <https://gist.github.com/a1beefa631bb0817292b05461f43634e>
- telepathy-haze <https://gist.github.com/ac5edb19c10d6029fd5636209c616c51>
- toxprpl <https://gist.github.com/fa93e25abd56ec2967c66a680f662a98>
- xfce.parole <https://gist.github.com/33ff3833d96025e4b27cd16fc28d549c>
- xpra <https://gist.github.com/9fdc1c6c08c4946238209b31e8203974>

  200 packages skipped due to time constraints:

- adapta-gtk-theme
- almanah
- apostrophe
- aravis
- astroid
- balsa
- bookworm
- bubblemail
- calls
- cawbird
- ...

  1 package built successfully:

- gupnp

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
