From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.09] gstreamer: 1.16.2 -> 1.18.2
Date: Wed, 17 Mar 2021 16:47:17 +0000
Message-ID: <116641.c801240524@nixpkgs.nixlore.dev>
In-Reply-To: <116641@nixpkgs.nixlore.dev>
References: <116641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116641#issuecomment-801240524
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116641` at 91a5daba run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  76 packages marked as broken and skipped:

- anki
- ankisyncd
- apostrophe
- bless
- bookworm
- cl
- couchdb
- couchdb2
- cq-editor
- cuter
- ...

  7 packages failed to build (new failures):

- brasero <https://gist.github.com/bd1cc9a493d84de4137806883dea4542>
- brasero-original <https://gist.github.com/819ed3434bab14b14365b6692e4bbb9a>
- farstream <https://gist.github.com/97bd6116085f051131eecac28bff0db7>
- fractal <https://gist.github.com/2da2d088772e206a65cde88da22405ab>
- gst_all_1.gst-plugins-good <https://gist.github.com/d919910bbb667fdc7b4eefc366ca1af4>
- kodelife <https://gist.github.com/08232c444fca90d733d762cd372b50ba>
- pitivi <https://gist.github.com/7fe0ddf6290e5879eeb9cf7d37ea485f>

  783 packages skipped due to time constraints:

- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- ahoviewer
- alarm-clock-applet
- almanah
- alpine-make-vm-image
- apitrace
- aqemu
- aravis
- asls
- ...

  36 packages built successfully:

- clutter <https://gist.github.com/6397aac1b089ecc2ef80b94a0432fc42> (gnome3.clutter)
- clutter-gtk <https://gist.github.com/f371a73b7cfbf36babadd319d758bfc9> (gnome3.clutter-gtk)
- cogl <https://gist.github.com/c8af43df1c6b09192b5f0bc6f7a99b0a> (gnome3.cogl)
- libcanberra-gtk2 <https://gist.github.com/51a691c680ac369cb5eabfaeb2d9e03a> (gnome2.libcanberra-gtk2)
- gnome3.gnome-clocks <https://gist.github.com/1137afc99904474c78fc917b23fb39c8>
- gnome3.gnome-settings-daemon <https://gist.github.com/7e394422120aa7a38d47965e9578dbc7> (gnome3.gnome_settings_daemon)
- gsound <https://gist.github.com/90c79b8b28a19ce605fdf7864685b986> (gnome3.gsound)
- gst_all_1.gst-devtools <https://gist.github.com/7aa065466eddfffcc2c8a360d30f0e3f>
- gst_all_1.gst-editing-services <https://gist.github.com/881ee900491237a2b72cdd7769e21fbd>
- gst_all_1.gst-libav <https://gist.github.com/a938a820ab3223b29da0beed4a45a819>
- gst_all_1.gst-plugins-bad <https://gist.github.com/a5d846d83071660ff243eaa7f5fa89cf>
- gst_all_1.gst-plugins-base <https://gist.github.com/ddad96d83356b279075b4269be5d0847>
- gst_all_1.gst-plugins-ugly <https://gist.github.com/91086c5b3bc0389016a5859dde7bc6ac>
- gst_all_1.gst-rtsp-server <https://gist.github.com/23c0000e544d07c6a34d9f017d72e92d>
- gst_all_1.gst-vaapi <https://gist.github.com/d0370c309013d8c35913883565963cbd>
- gst_all_1.gstreamer <https://gist.github.com/f7be41e437fee00be44246250adb9219>
- gupnp-dlna <https://gist.github.com/1ad362fa0917d44dd4be99aae52c1b0a>
- libcanberra <https://gist.github.com/5b6603b71b0ad399edee31338a441e56> (libcanberra_kde)
- libcanberra-gtk3 <https://gist.github.com/24bdd66f02a5a3762addf0e12f612c8e>
- libnice <https://gist.github.com/4636ff229c97b398ff27704d8baaf619>
- pantheon.elementary-dpms-helper <https://gist.github.com/57f2eca1db5ba13c09d7c9b3a133af7f>
- pantheon.elementary-notifications <https://gist.github.com/3d9b16e85d32970ff359fd9f25509aec>
- pantheon.elementary-settings-daemon <https://gist.github.com/dad698b4b8c6764a88ef9ed61fc10420>
- pantheon.switchboard <https://gist.github.com/e19e6b561d0d2e03e3a1ac7e097ea279>
- pantheon.switchboard-plug-about <https://gist.github.com/32bbb15e53eee4eb7a19226caa719231>
- pantheon.switchboard-plug-applications <https://gist.github.com/bf437f7f10f703c135f2f36eeabc422b>
- pantheon.switchboard-plug-bluetooth <https://gist.github.com/5c076f70b81ce100b284361899867a60>
- pantheon.switchboard-plug-datetime <https://gist.github.com/12e350a68c7ae7c3584bab5d4d355397>
- pantheon.switchboard-plug-mouse-touchpad <https://gist.github.com/cb749cba6f2d2fd799fe61878e254a14>
- pantheon.switchboard-plug-notifications <https://gist.github.com/54b86dca7fd444ec1c5c887da473032a>
- pantheon.switchboard-plug-power <https://gist.github.com/6328b0ace123c7ed7220786f89961a81>
- pantheon.switchboard-plug-sharing <https://gist.github.com/00daf298891a21a9fcac0f3f43e411dc>
- pantheon.switchboard-plug-sound <https://gist.github.com/4c42816968116d0bf6666716e86b178b>
- pympress <https://gist.github.com/08b31b3315ed65a05e81367df02f16be>
- python37Packages.gst-python <https://gist.github.com/24febde0797448f0758ad8d3b2620868>
- python38Packages.gst-python <https://gist.github.com/bb9b6574f713fc40a16761d3fd83534b>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/gst-python/default.nix:54:3:
```
   |
54 |   meta = {
   |   ^
```
--------------------------------

Result of `nixpkgs-review pr 116641` at 91a5daba run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  47 packages marked as broken and skipped:

- couchdb
- cuter
- digitalbitbox
- erlangR18
- erlangR19
- flamerobin
- gnome3.iagno
- herqq
- i-score
- lfe_1_2
- ...

  1 package failed to build (new failures):

- viber <https://gist.github.com/87d89bb6733ad6ce0da72ef50a472c86>

  970 packages skipped due to time constraints:

- Sylk
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aegisub
- ahoviewer
- alarm-clock-applet
- almanah
- alpine-make-vm-image
- amarok (amarok-kf5)
- anki
- ...

  42 packages built successfully:

- brasero
- brasero-original <https://gist.github.com/40709b4ffa71afd0e3aa95bc23fabd31>
- clutter <https://gist.github.com/06ebe4b6ad52617db9433bd7490caff0> (gnome3.clutter)
- clutter-gtk <https://gist.github.com/35d469b43e8c0f5da327498392af1b0e> (gnome3.clutter-gtk)
- cogl <https://gist.github.com/191a85d7b058f46d47f47b826bdd12b9> (gnome3.cogl)
- farstream <https://gist.github.com/5e317b94dbebae5329b8354b91ad28c6>
- fractal <https://gist.github.com/50f976dcf0829cd047252fdc61fb3cd6>
- gnome2.libbonoboui <https://gist.github.com/1307314cb2e2fb88621a1428a680db39>
- libcanberra-gtk2 <https://gist.github.com/93703355c8d3ac16497b99280d78a6cb> (gnome2.libcanberra-gtk2)
- gnome2.libgnome <https://gist.github.com/b974685d314c8369d0ffe09caae67c6a>
- gnome2.libgnomeui <https://gist.github.com/4ec6bb2f1927abbc19a7147a4240711a>
- gnome3.gnome-clocks <https://gist.github.com/14db97bc90f16c2e9d1963af993527ec>
- gsound <https://gist.github.com/a57ae3217c902ee0f9f4156470613db1> (gnome3.gsound)
- googleearth <https://gist.github.com/d80f2bb8c68dbf1dae1bf1c1bb61debd>
- gst_all_1.gst-devtools <https://gist.github.com/e114e1c2cad5e4633d78bb2c934c47c2>
- gst_all_1.gst-editing-services <https://gist.github.com/80d04b4edff86fe8ae50e6dbcff0c5f4>
- gst_all_1.gst-libav <https://gist.github.com/d8067390418f1ff3374af281d36e6a4a>
- gst_all_1.gst-plugins-bad <https://gist.github.com/f41f047067f8588dee55fb8184bb4219>
- gst_all_1.gst-plugins-base <https://gist.github.com/1d290d864c9c33bfc435ca60a27b848a>
- gst_all_1.gst-plugins-good <https://gist.github.com/8e9ddb842538ab6f949411b75e36d767>
- gst_all_1.gst-plugins-ugly <https://gist.github.com/5a6daa66bb63b1684ceb90b4b331553a>
- gst_all_1.gst-rtsp-server <https://gist.github.com/7ee4a75f9f04102488fe9d6b42244518>
- gst_all_1.gst-vaapi <https://gist.github.com/60c12dca82ea8c04eed70d52ea4a31a2>
- gst_all_1.gstreamer <https://gist.github.com/16d3311e3943aa6fca0c1d3a5473dc68>
- gupnp-dlna <https://gist.github.com/83914469f1905efa0619256351329859>
- hpmyroom <https://gist.github.com/af166d1288d90e763d965bc02f0632f8>
- kodelife <https://gist.github.com/138a38eba58153afa045f8c291762c78>
- libcanberra <https://gist.github.com/25a3941d57f3a74b6a7fd08c678661ea> (libcanberra_kde)
- libcanberra-gtk3 <https://gist.github.com/d0edcaf515ae92febcfe95bb85b373c2>
- libnice <https://gist.github.com/affe4ef2a66dd4595a5065c6b70a690b>
- pantheon.elementary-notifications <https://gist.github.com/08d4acb5028f0b0344b2e1ba0195e753>
- pantheon.switchboard <https://gist.github.com/1440e6e3ddd367b407a7a00510630344>
- pantheon.switchboard-plug-about <https://gist.github.com/9bcf63f1966a14ad9db442496b13c4f4>
- pantheon.switchboard-plug-applications <https://gist.github.com/7469976e67d36559e70f16e2fadc552f>
- pantheon.switchboard-plug-bluetooth <https://gist.github.com/4caa4c6292c7e9766bef6e5fa0125de5>
- pantheon.switchboard-plug-datetime <https://gist.github.com/b301ba2b6a942fd79279ce40b651686a>
- pantheon.switchboard-plug-notifications <https://gist.github.com/c4baa5c47e7529aa3d19d06306e03024>
- pantheon.switchboard-plug-sharing <https://gist.github.com/8c33e16fbd029252f4d17029690de5e7>
- pitivi <https://gist.github.com/fc65c1cdcb02ea60c8d298aec3e5d862>
- python37Packages.gst-python <https://gist.github.com/c43a205b465318bfe58211d0e9fedac7>
- python38Packages.gst-python <https://gist.github.com/4ad45d6da4fd8345de209893cdb7b577>
- spice <https://gist.github.com/a424202825d64df3cec699c84bba3cc0>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/gst-python/default.nix:54:3:
```
   |
54 |   meta = {
   |   ^
```
