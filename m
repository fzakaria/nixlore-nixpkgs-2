From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] libtiff: fix two security issues
Date: Sun, 14 Mar 2021 05:18:45 +0000
Message-ID: <116280.c798835035@nixpkgs.nixlore.dev>
In-Reply-To: <116280@nixpkgs.nixlore.dev>
References: <116280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116280#issuecomment-798835035
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116280` at 4c1527e8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  524 packages marked as broken and skipped:

- Literate
- OVMF-CSM
- agdaPackages.iowa-stdlib
- aldor
- alliance
- ams-lv2
- amsn
- anki
- ankisyncd
- apfelgrid
- ...

  1 package failed to build (new failures):

- cnijfilter2 <https://gist.github.com/ee89c0e14dd90b8a1b0b9b2661697135>

  6163 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- EmptyEpsilon
- OVMF
- OVMF-secureBoot
- R
- SDL
- SDL2_gfx
- SDL2_image
- SDL2_mixer
- ...

  58 packages built successfully:

- SDL2 <https://gist.github.com/f0cad577aa867bc1d4aa93f14c7f5948>
- asciidoctor <https://gist.github.com/2f0448e2374952b7a3349575b4609363>
- at-spi2-atk <https://gist.github.com/c573bc6eb8d64c6c9a7444eb1ba045fa>
- at-spi2-core <https://gist.github.com/1889296386971734ab5dab0ba357204d>
- atk <https://gist.github.com/b941bae92488ad86bf145c9a96748b3a> (gnome2.atk ,gnome3.atk)
- cairo <https://gist.github.com/ea4b8f90a5a0ff8a5993933edeb6175e> (gnome2.cairo)
- cups <https://gist.github.com/636d879a32b83f5fc223d761d1288b67>
- dejavu_fonts
- egl-wayland <https://gist.github.com/0f76cac6c36e19b66191b87157cd0754>
- epoxy <https://gist.github.com/5bc17ac1b158ae2ff3290497af63a4dc>
- fontconfig <https://gist.github.com/829677db9f1b2b83bd68e25fca49402d>
- gd <https://gist.github.com/2ffe78dd8aa8d09521ec0c550a1c0023>
- gdk-pixbuf <https://gist.github.com/ee80accc9c606f326bf23b08a736fd89>
- gnome2.GConf <https://gist.github.com/45221fd12a977b17a3a9d8571d156842>
- libsoup <https://gist.github.com/0113d4956e5fa761ced3f4b4d0964614> (gnome2.libsoup)
- gobject-introspection <https://gist.github.com/4cddafa0290daaf2dfe9f14060a34da1> (gnome3.gobject-introspection)
- libgudev <https://gist.github.com/6bee604d9c249a22e38957013b2f82e8> (gnome3.libgudev)
- harfbuzz <https://gist.github.com/6e7d315c9386ab78950f15435d82658f>
- json-glib <https://gist.github.com/ef947cadfb4bdf7a92555b73c0966ed6>
- lcms2 <https://gist.github.com/54bb0d51c07647075b2297aa3d6c3d7d>
- libGLU <https://gist.github.com/fafb0921479a6b1eca381e493956250c> (mesa_glu)
- libass <https://gist.github.com/03b55c3dafb7e2a3a69ec2e6df747efe>
- libdevil <https://gist.github.com/592f56e7200e7066e3652c439a65f731>
- libdevil-nox <https://gist.github.com/dbeb1d725d9a8463911addf036af04dc>
- libical <https://gist.github.com/d5954f07155642fb0900728c3b85ae53>
- libinput <https://gist.github.com/afd96478a94ab006953bfc62d469221a>
- libmbim <https://gist.github.com/80224d6e650bb8696b7b3bda9eae0244>
- libmng <https://gist.github.com/09f0a21d0f819f3a7d469dac085705b9>
- libnotify <https://gist.github.com/65cde5a61ccf2d4b52123a7d06150e23>
- libtiff <https://gist.github.com/2d5948e8c8d244cf37f407446d56277d>
- libva <https://gist.github.com/3c9bb815c7e9501e92d487455f69c475>
- libva-minimal <https://gist.github.com/bc3882df7129fee1bd7b11f9472dbb90>
- libwacom <https://gist.github.com/a8928ce8d91d27c08eb7402ee402ef18>
- libwebp <https://gist.github.com/2cb08baefc7664c3f2794c22773f7cdc>
- mesa <https://gist.github.com/58eb42579b36c6eaccf5f28cff34b805>
- openjdk8-bootstrap <https://gist.github.com/53bb6bd451d9a60f75c1287928936f11>
- openjpeg <https://gist.github.com/0e3633922ce8ddb8d9fc0fc26194d692> (openjpeg_2)
- pango <https://gist.github.com/91786802e3e401cabac139a9d801f897>
- pngquant <https://gist.github.com/476a552c3190d9e440f1b5ddcb320144>
- polkit <https://gist.github.com/9983fd982b5bdede4e04c21759d37e52>
- python27Packages.pycairo <https://gist.github.com/23529cb5ca7fd4fb8ce7631b83dd4685>
- python37Packages.pycairo <https://gist.github.com/4e582f157b2d608fc1f9f5d1cfae24d8>
- python38Packages.dbus-python <https://gist.github.com/21ac7c7e72a82aa35ceb5d0abd94806e>
- python38Packages.fontforge <https://gist.github.com/6eb8c4871cb1ed8ac422dc6f24bfdf75>
- python38Packages.keyring <https://gist.github.com/c6e18d947687c6343fbc092cc5890676>
- python38Packages.pillow <https://gist.github.com/07748ca3b018832d77b958dbcd03e128>
- python38Packages.pycairo <https://gist.github.com/bc5124183a6d721ed36b7dcbeeae733f>
- python38Packages.pygobject3 <https://gist.github.com/05f10d67bcc3769c4c60ec114e7be4fa>
- python38Packages.reportlab <https://gist.github.com/65fa053f7cf1707652cf5fb802d4c2ce>
- samsung-unified-linux-driver <https://gist.github.com/252a2926345efe3c2bc3c2865e90abfc> (samsung-unified-linux-driver_4_01_17)
- samsung-unified-linux-driver_1_00_37 <https://gist.github.com/1c7bcc6fc909d8c8097b884f6d7847ff>
- tix <https://gist.github.com/37efc6a7e0d67036f1350cf084603b7e>
- tk <https://gist.github.com/5b1ed1674088cc5b38754aadaa113b9c> (tk-8_6)
- vulkan-loader <https://gist.github.com/cb6a134c37f0d3469a3aa36cfc1ab90a>
- wayland <https://gist.github.com/243709cea66872ac24a54e910307e7b4>
- wayland-protocols <https://gist.github.com/ef9492cc974cf67adcfd815627d2f0ff>
- xlibsWrapper <https://gist.github.com/8f3dbc3e123692846c993a4e619acfc2> (xorg.xlibsWrapper)
- xorg.libXft <https://gist.github.com/fc4e5ffe3a1797a37d602f83863b6f0d>

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libtiff/default.nix:44:3:
```
   |
44 |   meta = with stdenv.lib; {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/libtiff/default.nix:24:5:
```
   |
24 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/libtiff/default.nix:29:5:
```
   |
29 |     (fetchpatch {
   |     ^
```
