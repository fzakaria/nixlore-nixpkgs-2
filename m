From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_wxGTK30:_3.0.4_=E2=86=92_3.0.5?=
Date: Wed, 17 Feb 2021 03:34:27 +0000
Message-ID: <113092.c780273760@nixpkgs.nixlore.dev>
In-Reply-To: <113092@nixpkgs.nixlore.dev>
References: <113092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113092#issuecomment-780273760
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113092` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

8 packages marked as broken and skipped:

- couchdb
- cuter
- erlangR18
- erlangR19
- flamerobin
- lfe_1_2
- yaws
- zeroad

  2 packages failed to build and already failed to build on hydra master:

- sladeUnstable: log was empty
- springLobby: log was empty

117 packages built:

- aegisub
- asls
- boinc
- bossa
- cl
- codeblocks
- codeblocksFull
- couchdb2
- couchdb3
- cubicsdr
- curaByDagoma
- cura_stable
- displaycal
- dolphinEmu
- dvdstyler
- ejabberd
- electricsheep
- elixir (elixir_1_11)
- elixir_1_10
- elixir_1_7
- elixir_1_8
- elixir_1_9
- erlang (erlangR23)
- erlangR20
- erlangR21
- erlangR22
- erlang_javac
- erlang_odbc
- erlang_odbc_javac
- far2l
- filezilla
- fityk
- gnss-sdr
- gnuradio3_7
- gnuradio3_7-unwrapped
- golly
- golly-beta
- gqrx
- gr-ais
- gr-gsm
- gr-limesdr
- gr-nacl
- gr-osmosdr
- gr-rds
- grass
- hugin
- kicad-small
- kicad-unstable-small
- lenmus
- lfe (lfe_1_3)
- limesuite
- loxodo
- lutris
- lutris-free
- mavproxy
- mediainfo-gui
- mercury
- metamorphose2
- mmex
- notmuch-bower
- odamex
- opencpn
- pcsx2
- perl530Packages.AlienWxWidgets
- perl530Packages.AppMusicChordPro
- perl530Packages.Wx
- perl530Packages.WxGLCanvas
- perl532Packages.AlienWxWidgets
- perl532Packages.AppMusicChordPro
- perl532Packages.Wx
- perl532Packages.WxGLCanvas
- phd2
- playonlinux
- plover.stable
- poedit
- printrun
- pwsafe
- python37Packages.kicad
- python37Packages.soapysdr-with-plugins
- python37Packages.wxPython_4_0
- python38Packages.kicad
- python38Packages.soapysdr-with-plugins
- python38Packages.wxPython_4_0
- python39Packages.kicad
- python39Packages.soapysdr-with-plugins
- python39Packages.wxPython_4_0
- qradiolink
- quisk
- radiotray-ng
- rebar
- rebar3
- rehex
- relxExe
- rtl_433
- scyther
- sdrangel
- slade
- slic3r
- soapysdr-with-plugins
- sooperlooper
- spek
- torchat
- tsung
- urh
- veracrypt
- welle-io
- wings
- winpdb
- woeusb
- wxGTK30 (wxGTK30-gtk2)
- wxGTK30-gtk3
- wxSVG
- wxmaxima
- wxsqlite3
- wxsqliteplus
- xchm
- xylib

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

aegisub:

Unused argument: `config`.
Near pkgs/applications/video/aegisub/default.nix:2:3:
```
  |
2 | , config
  |   ^
```
asls:

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/misc/asls/default.nix:16:3:
```
   |
16 |   installPhase = "install -Dm755 -t $out/bin asls";
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

boinc:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/science/misc/boinc/default.nix:40:3:
```
   |
40 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

bossa:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/tools/misc/bossa/default.nix:39:3:
```
   |
39 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/misc/bossa/default.nix:34:3:
```
   |
34 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/tools/misc/bossa/default.nix:25:15:
```
   |
25 |   patches = [ ./bossa-no-applet-build.patch ];
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

cl:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/cl/default.nix:28:3:
```
   |
28 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/libraries/cl/default.nix:16:3:
```
   |
16 |   buildPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/cl/default.nix:22:3:
```
   |
22 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

codeblocksFull:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/editors/codeblocks/default.nix:38:5:
```
   |
38 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/editors/codeblocks/default.nix:21:15:
```
   |
21 |   patches = [ ./writable-projects.patch ];
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

codeblocks:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/editors/codeblocks/default.nix:38:5:
```
   |
38 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/editors/codeblocks/default.nix:21:15:
```
   |
21 |   patches = [ ./writable-projects.patch ];
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

couchdb2:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/http/couchdb/2.0.0.nix:55:5:
```
   |
55 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/servers/http/couchdb/2.0.0.nix:36:3:
```
   |
36 |   configurePhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/servers/http/couchdb/2.0.0.nix:40:3:
```
   |
40 |   buildPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/http/couchdb/2.0.0.nix:44:3:
```
   |
44 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

couchdb3:

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/http/couchdb/3.nix:26:3:
```
   |
26 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
Unused argument: `coreutils`.
Near pkgs/servers/http/couchdb/3.nix:2:3:
```
  |
2 | , coreutils, bash, makeWrapper, python3 }:
  |   ^
```
Unused argument: `bash`.
Near pkgs/servers/http/couchdb/3.nix:2:14:
```
  |
2 | , coreutils, bash, makeWrapper, python3 }:
  |              ^
```
Unused argument: `makeWrapper`.
Near pkgs/servers/http/couchdb/3.nix:2:20:
```
  |
2 | , coreutils, bash, makeWrapper, python3 }:
  |                    ^
```
curaByDagoma:

`agpl3` is a deprecated license, check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/curabydagoma/default.nix:72:5:
```
   |
72 |     license = licenses.agpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/misc/curabydagoma/default.nix:34:3:
```
   |
34 |   buildPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/curabydagoma/default.nix:41:3:
```
   |
41 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

cura_stable:

`agpl3` is a deprecated license, check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/cura/stable.nix:70:5:
```
   |
70 |     license = licenses.agpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/misc/cura/stable.nix:67:3:
```
   |
67 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/applications/misc/cura/stable.nix:33:3:
```
   |
33 |   configurePhase = "";
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/misc/cura/stable.nix:34:3:
```
   |
34 |   buildPhase = "";
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/cura/stable.nix:38:3:
```
   |
38 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/misc/cura/stable.nix:36:15:
```
   |
36 |   patches = [ ./numpy-cast.patch ];
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

displaycal:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

dvdstyler:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/video/dvdstyler/default.nix:81:5:
```
   |
81 |     license = with licenses; gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
bison is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/video/dvdstyler/default.nix:31:3:
```
   |
31 |   buildInputs =
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
flex is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/video/dvdstyler/default.nix:31:3:
```
   |
31 |   buildInputs =
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/video/dvdstyler/default.nix:31:3:
```
   |
31 |   buildInputs =
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
xmlto is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/video/dvdstyler/default.nix:31:3:
```
   |
31 |   buildInputs =
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
yacc is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/video/dvdstyler/default.nix:31:3:
```
   |
31 |   buildInputs =
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
zip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/video/dvdstyler/default.nix:31:3:
```
   |
31 |   buildInputs =
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

ejabberd:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/xmpp/ejabberd/default.nix:115:5:
```
    |
115 |     license = licenses.gpl2;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/xmpp/ejabberd/default.nix:37:3:
```
   |
37 |   buildInputs = [ erlang openssl expat libyaml gd makeWrapper ]
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

electricsheep:

`gpl1` is a deprecated license, check if project uses `gpl1Plus` or `gpl1Only` and change `meta.license` accordingly.

Near pkgs/misc/screensavers/electricsheep/default.nix:45:5:
```
   |
45 |     license = licenses.gpl1;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

elixir_1_10:

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/interpreters/elixir/generic-builder.nix:23:5:
```
   |
23 |     buildInputs = [ erlang makeWrapper ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

elixir_1_7:

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/interpreters/elixir/generic-builder.nix:23:5:
```
   |
23 |     buildInputs = [ erlang makeWrapper ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

elixir_1_8:

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/interpreters/elixir/generic-builder.nix:23:5:
```
   |
23 |     buildInputs = [ erlang makeWrapper ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

elixir_1_9:

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/interpreters/elixir/generic-builder.nix:23:5:
```
   |
23 |     buildInputs = [ erlang makeWrapper ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

elixir:

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/interpreters/elixir/generic-builder.nix:23:5:
```
   |
23 |     buildInputs = [ erlang makeWrapper ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

erlang_javac:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'temp > NULL' doesn't match anything in file 'lib/wx/c_src/wxe_impl.cpp'
substituteStream(): WARNING: pattern '-Wl,-no_weak_imports' doesn't match anything in file 'erts/configure.in'
```
Please check the offending substituteInPlace for typos or changes in source.

Unused argument: `sha256`.
Near pkgs/development/interpreters/erlang/generic-builder.nix:11:3:
```
   |
11 | , sha256 ? null
   |   ^
```
Unused argument: `rev`.
Near pkgs/development/interpreters/erlang/generic-builder.nix:12:3:
```
   |
12 | , rev ? "OTP-${version}"
   |   ^
```
erlang:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'temp > NULL' doesn't match anything in file 'lib/wx/c_src/wxe_impl.cpp'
substituteStream(): WARNING: pattern '-Wl,-no_weak_imports' doesn't match anything in file 'erts/configure.in'
```
Please check the offending substituteInPlace for typos or changes in source.

Unused argument: `sha256`.
Near pkgs/development/interpreters/erlang/generic-builder.nix:11:3:
```
   |
11 | , sha256 ? null
   |   ^
```
Unused argument: `rev`.
Near pkgs/development/interpreters/erlang/generic-builder.nix:12:3:
```
   |
12 | , rev ? "OTP-${version}"
   |   ^
```
erlang_odbc_javac:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'temp > NULL' doesn't match anything in file 'lib/wx/c_src/wxe_impl.cpp'
substituteStream(): WARNING: pattern '-Wl,-no_weak_imports' doesn't match anything in file 'erts/configure.in'
```
Please check the offending substituteInPlace for typos or changes in source.

Unused argument: `sha256`.
Near pkgs/development/interpreters/erlang/generic-builder.nix:11:3:
```
   |
11 | , sha256 ? null
   |   ^
```
Unused argument: `rev`.
Near pkgs/development/interpreters/erlang/generic-builder.nix:12:3:
```
   |
12 | , rev ? "OTP-${version}"
   |   ^
```
erlang_odbc:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'temp > NULL' doesn't match anything in file 'lib/wx/c_src/wxe_impl.cpp'
substituteStream(): WARNING: pattern '-Wl,-no_weak_imports' doesn't match anything in file 'erts/configure.in'
```
Please check the offending substituteInPlace for typos or changes in source.

Unused argument: `sha256`.
Near pkgs/development/interpreters/erlang/generic-builder.nix:11:3:
```
   |
11 | , sha256 ? null
   |   ^
```
Unused argument: `rev`.
Near pkgs/development/interpreters/erlang/generic-builder.nix:12:3:
```
   |
12 | , rev ? "OTP-${version}"
   |   ^
```
erlangR20:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'temp > NULL' doesn't match anything in file 'lib/wx/c_src/wxe_impl.cpp'
```
Please check the offending substituteInPlace for typos or changes in source.

Unused argument: `sha256`.
Near pkgs/development/interpreters/erlang/generic-builder.nix:11:3:
```
   |
11 | , sha256 ? null
   |   ^
```
Unused argument: `rev`.
Near pkgs/development/interpreters/erlang/generic-builder.nix:12:3:
```
   |
12 | , rev ? "OTP-${version}"
   |   ^
```
erlangR21:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'temp > NULL' doesn't match anything in file 'lib/wx/c_src/wxe_impl.cpp'
```
Please check the offending substituteInPlace for typos or changes in source.

Unused argument: `sha256`.
Near pkgs/development/interpreters/erlang/generic-builder.nix:11:3:
```
   |
11 | , sha256 ? null
   |   ^
```
Unused argument: `rev`.
Near pkgs/development/interpreters/erlang/generic-builder.nix:12:3:
```
   |
12 | , rev ? "OTP-${version}"
   |   ^
```
erlangR22:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'temp > NULL' doesn't match anything in file 'lib/wx/c_src/wxe_impl.cpp'
```
Please check the offending substituteInPlace for typos or changes in source.

Unused argument: `sha256`.
Near pkgs/development/interpreters/erlang/generic-builder.nix:11:3:
```
   |
11 | , sha256 ? null
   |   ^
```
Unused argument: `rev`.
Near pkgs/development/interpreters/erlang/generic-builder.nix:12:3:
```
   |
12 | , rev ? "OTP-${version}"
   |   ^
```
far2l:

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/far2l/default.nix:47:3:
```
   |
47 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
Unused argument: `fetchpatch`.
Near pkgs/applications/misc/far2l/default.nix:1:33:
```
  |
1 | { lib, stdenv, fetchFromGitHub, fetchpatch, makeWrapper, cmake, pkg-config, wxGTK30, glib, pcre, m4, bash
  |                                 ^
```
filezilla:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/ftp/filezilla/default.nix:66:5:
```
   |
66 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

fityk:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/science/misc/fityk/default.nix:24:5:
```
   |
24 |     license = lib.licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/science/misc/fityk/default.nix:22:3:
```
   |
22 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
swig is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/science/misc/fityk/default.nix:19:3:
```
   |
19 |   buildInputs = [ wxGTK30 boost lua zlib bzip2 xylib readline
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

gnss-sdr:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/radio/gnss-sdr/default.nix:72:3:
```
   |
72 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

gnuradio3_7:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/radio/gnuradio/shared.nix:128:5:
```
    |
128 |     license = licenses.gpl3;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/radio/gnuradio/wrapper.nix:107:3:
```
    |
107 |   buildInputs = [
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

gnuradio3_7-unwrapped:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/radio/gnuradio/shared.nix:128:5:
```
    |
128 |     license = licenses.gpl3;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

golly-beta:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/science/misc/golly/beta.nix:46:5:
```
   |
46 |     license = lib.licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
perl is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/science/misc/golly/beta.nix:25:3:
```
   |
25 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

golly:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/science/misc/golly/default.nix:34:5:
```
   |
34 |     license = lib.licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
perl is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/science/misc/golly/default.nix:11:3:
```
   |
11 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

gqrx:

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/development/libraries/qt-5/mkDerivation.nix:25:5:
```
   |
25 |     enableParallelBuilding = args.enableParallelBuilding or true;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md

gr-ais:

swig is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/radio/gnuradio/ais.nix:37:3:
```
   |
37 |   buildInputs = [ boost gnuradio cppunit gr-osmosdr log4cpp ]
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/radio/gnuradio/ais.nix:30:5:
```
   |
30 |     (fetchpatch {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

grass:

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/gis/grass/default.nix:28:3:
```
   |
28 |   patchPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md
bison is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/gis/grass/default.nix:18:3:
```
   |
18 |   buildInputs = [ flex bison zlib proj gdal libtiff libpng fftw sqlite cairo proj
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
flex is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/gis/grass/default.nix:18:3:
```
   |
18 |   buildInputs = [ flex bison zlib proj gdal libtiff libpng fftw sqlite cairo proj
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/gis/grass/default.nix:18:3:
```
   |
18 |   buildInputs = [ flex bison zlib proj gdal libtiff libpng fftw sqlite cairo proj
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
yacc is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/gis/grass/default.nix:18:3:
```
   |
18 |   buildInputs = [ flex bison zlib proj gdal libtiff libpng fftw sqlite cairo proj
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

gr-gsm:

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/radio/gnuradio/gsm.nix:20:3:
```
   |
20 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
swig is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/radio/gnuradio/gsm.nix:20:3:
```
   |
20 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

gr-nacl:

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/radio/gnuradio/nacl.nix:20:3:
```
   |
20 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
swig is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/radio/gnuradio/nacl.nix:20:3:
```
   |
20 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

gr-osmosdr:

swig is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/radio/gnuradio/osmosdr.nix:27:3:
```
   |
27 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

gr-rds:

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/radio/gnuradio/rds.nix:19:3:
```
   |
19 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
swig is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/radio/gnuradio/rds.nix:19:3:
```
   |
19 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

kicad-small:

`agpl3` is a deprecated license, check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/science/electronics/kicad/default.nix:254:5:
```
    |
254 |     license = lib.licenses.agpl3;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/science/electronics/kicad/default.nix:215:3:
```
    |
215 |   installPhase =
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
Unused argument: `opencascade`.
Near pkgs/applications/science/electronics/kicad/default.nix:18:3:
```
   |
18 | , opencascade
   |   ^
```
Unused argument: `opencascade-occt`.
Near pkgs/applications/science/electronics/kicad/default.nix:21:3:
```
   |
21 | , opencascade-occt
   |   ^
```
Unused argument: `swig`.
Near pkgs/applications/science/electronics/kicad/default.nix:27:3:
```
   |
27 | , swig
   |   ^
```
Unused argument: `valgrind`.
Near pkgs/applications/science/electronics/kicad/default.nix:30:3:
```
   |
30 | , valgrind
   |   ^
```
kicad-unstable-small:

`agpl3` is a deprecated license, check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/science/electronics/kicad/default.nix:254:5:
```
    |
254 |     license = lib.licenses.agpl3;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/science/electronics/kicad/default.nix:215:3:
```
    |
215 |   installPhase =
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
Unused argument: `opencascade`.
Near pkgs/applications/science/electronics/kicad/default.nix:18:3:
```
   |
18 | , opencascade
   |   ^
```
Unused argument: `opencascade-occt`.
Near pkgs/applications/science/electronics/kicad/default.nix:21:3:
```
   |
21 | , opencascade-occt
   |   ^
```
Unused argument: `swig`.
Near pkgs/applications/science/electronics/kicad/default.nix:27:3:
```
   |
27 | , swig
   |   ^
```
Unused argument: `valgrind`.
Near pkgs/applications/science/electronics/kicad/default.nix:30:3:
```
   |
30 | , valgrind
   |   ^
```
lenmus:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/misc/lenmus/default.nix:20:5:
```
   |
20 |     (fetchpatch {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/misc/lenmus/default.nix:24:5:
```
   |
24 |     (fetchpatch {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

lfe:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/usr/bin/env' doesn't match anything in file '/nix/store/r083pl1bmgdi4h58vy5b027xs1nhy51y-lfe-1.3/bin/lfe'
substituteStream(): WARNING: pattern '/usr/bin/env' doesn't match anything in file '/nix/store/r083pl1bmgdi4h58vy5b027xs1nhy51y-lfe-1.3/bin/lfec'
substituteStream(): WARNING: pattern '/usr/bin/env' doesn't match anything in file '/nix/store/r083pl1bmgdi4h58vy5b027xs1nhy51y-lfe-1.3/bin/lfedoc'
substituteStream(): WARNING: pattern '/usr/bin/env' doesn't match anything in file '/nix/store/r083pl1bmgdi4h58vy5b027xs1nhy51y-lfe-1.3/bin/lfescript'
```
Please check the offending substituteInPlace for typos or changes in source.

A likely typo in `buildPlugins` argument was found, did you mean `buildFlags`?

Near pkgs/development/beam-modules/build-rebar3.nix:44:5:
```
   |
44 |     buildPlugins = ownPlugins;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/beam-modules/build-rebar3.nix:38:5:
```
   |
38 |     buildInputs = buildInputs ++ [ erlang rebar3 openssl libyaml ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near lib/attrsets.nix:212:41:
```
    |
212 |   nameValuePair = name: value: { inherit name value; };
    |                                         ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/interpreters/lfe/generic-builder.nix:42:19:
```
   |
42 |   patches     = [ ./no-test-deps.patch ./dedup-ebins.patch ] ++ patches;
   |                   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/interpreters/lfe/generic-builder.nix:42:40:
```
   |
42 |   patches     = [ ./no-test-deps.patch ./dedup-ebins.patch ] ++ patches;
   |                                        ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Unused argument: `sha256`.
Near pkgs/development/interpreters/lfe/generic-builder.nix:6:3:
```
  |
6 | , sha256 ? null
  |   ^
```
Unused argument: `rev`.
Near pkgs/development/interpreters/lfe/generic-builder.nix:7:3:
```
  |
7 | , rev ? version
  |   ^
```
loxodo:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

lutris-free:

Unused argument: `paths`.
Near pkgs/build-support/trivial-builders.nix:284:12:
```
    |
284 |          , paths
    |            ^
```
lutris:

Unused argument: `paths`.
Near pkgs/build-support/trivial-builders.nix:284:12:
```
    |
284 |          , paths
    |            ^
```
mediainfo-gui:

desktop-file-utils is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/misc/mediainfo-gui/default.nix:13:3:
```
   |
13 |   buildInputs = [ libzen libmediainfo wxGTK30-gtk3 desktop-file-utils libSM
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

mercury:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/mercury/default.nix:58:5:
```
   |
58 |     license     = lib.licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/development/compilers/mercury/default.nix:16:3:
```
   |
16 |   patchPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/compilers/mercury/default.nix:60:5:
```
   |
60 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
bison is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/compilers/mercury/default.nix:13:3:
```
   |
13 |   buildInputs = [ gcc flex bison texinfo jdk erlang makeWrapper
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
flex is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/compilers/mercury/default.nix:13:3:
```
   |
13 |   buildInputs = [ gcc flex bison texinfo jdk erlang makeWrapper
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/compilers/mercury/default.nix:13:3:
```
   |
13 |   buildInputs = [ gcc flex bison texinfo jdk erlang makeWrapper
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
yacc is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/compilers/mercury/default.nix:13:3:
```
   |
13 |   buildInputs = [ gcc flex bison texinfo jdk erlang makeWrapper
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

metamorphose2:

A likely typo in `buildInput` argument was found, did you mean `buildInputs`?

Near pkgs/applications/misc/metamorphose2/default.nix:30:3:
```
   |
30 |   buildInput = [ gettext python27 ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md

notmuch-bower:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/mailreaders/notmuch-bower/default.nix:33:5:
```
   |
33 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/mailreaders/notmuch-bower/default.nix:20:3:
```
   |
20 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

odamex:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/games/odamex/default.nix:18:5:
```
   |
18 |     license = lib.licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

opencpn:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/opencpn/default.nix:28:5:
```
   |
28 |     license = lib.licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

plover.stable:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/plover/default.nix:12:7:
```
   |
12 |       license     = licenses.gpl2;
   |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `qtbase`.
Near pkgs/applications/misc/plover/default.nix:2:3:
```
  |
2 |   qtbase, mkDerivationWith }:
  |   ^
```
python37Packages.kicad:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'unknown' doesn't match anything in file 'CMakeModules/KiCadVersion.cmake'
```
Please check the offending substituteInPlace for typos or changes in source.

Unused argument: `fetchFromGitLab`.
Near pkgs/applications/science/electronics/kicad/base.nix:2:3:
```
  |
2 | , fetchFromGitLab
  |   ^
```
Unused argument: `fetchpatch`.
Near pkgs/applications/science/electronics/kicad/base.nix:21:3:
```
   |
21 | , fetchpatch
   |   ^
```
Unused argument: `callPackage`.
Near pkgs/applications/science/electronics/kicad/base.nix:23:3:
```
   |
23 | , callPackage
   |   ^
```
Unused argument: `baseName`.
Near pkgs/applications/science/electronics/kicad/base.nix:26:3:
```
   |
26 | , baseName
   |   ^
```
python37Packages.wxPython_4_0:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/wxPython/4.0.nix:72:3:
```
   |
72 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `numpy`.
Near pkgs/development/python-modules/wxPython/4.0.nix:13:3:
```
   |
13 | , numpy
   |   ^
```
Unused argument: `pillow`.
Near pkgs/development/python-modules/wxPython/4.0.nix:14:3:
```
   |
14 | , pillow
   |   ^
```
Unused argument: `six`.
Near pkgs/development/python-modules/wxPython/4.0.nix:15:3:
```
   |
15 | , six
   |   ^
```
python38Packages.kicad:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'unknown' doesn't match anything in file 'CMakeModules/KiCadVersion.cmake'
```
Please check the offending substituteInPlace for typos or changes in source.

Unused argument: `fetchFromGitLab`.
Near pkgs/applications/science/electronics/kicad/base.nix:2:3:
```
  |
2 | , fetchFromGitLab
  |   ^
```
Unused argument: `fetchpatch`.
Near pkgs/applications/science/electronics/kicad/base.nix:21:3:
```
   |
21 | , fetchpatch
   |   ^
```
Unused argument: `callPackage`.
Near pkgs/applications/science/electronics/kicad/base.nix:23:3:
```
   |
23 | , callPackage
   |   ^
```
Unused argument: `baseName`.
Near pkgs/applications/science/electronics/kicad/base.nix:26:3:
```
   |
26 | , baseName
   |   ^
```
python38Packages.wxPython_4_0:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/wxPython/4.0.nix:72:3:
```
   |
72 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `numpy`.
Near pkgs/development/python-modules/wxPython/4.0.nix:13:3:
```
   |
13 | , numpy
   |   ^
```
Unused argument: `pillow`.
Near pkgs/development/python-modules/wxPython/4.0.nix:14:3:
```
   |
14 | , pillow
   |   ^
```
Unused argument: `six`.
Near pkgs/development/python-modules/wxPython/4.0.nix:15:3:
```
   |
15 | , six
   |   ^
```
python39Packages.kicad:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'unknown' doesn't match anything in file 'CMakeModules/KiCadVersion.cmake'
```
Please check the offending substituteInPlace for typos or changes in source.

Unused argument: `fetchFromGitLab`.
Near pkgs/applications/science/electronics/kicad/base.nix:2:3:
```
  |
2 | , fetchFromGitLab
  |   ^
```
Unused argument: `fetchpatch`.
Near pkgs/applications/science/electronics/kicad/base.nix:21:3:
```
   |
21 | , fetchpatch
   |   ^
```
Unused argument: `callPackage`.
Near pkgs/applications/science/electronics/kicad/base.nix:23:3:
```
   |
23 | , callPackage
   |   ^
```
Unused argument: `baseName`.
Near pkgs/applications/science/electronics/kicad/base.nix:26:3:
```
   |
26 | , baseName
   |   ^
```
python39Packages.wxPython_4_0:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/wxPython/4.0.nix:72:3:
```
   |
72 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `numpy`.
Near pkgs/development/python-modules/wxPython/4.0.nix:13:3:
```
   |
13 | , numpy
   |   ^
```
Unused argument: `pillow`.
Near pkgs/development/python-modules/wxPython/4.0.nix:14:3:
```
   |
14 | , pillow
   |   ^
```
Unused argument: `six`.
Near pkgs/development/python-modules/wxPython/4.0.nix:15:3:
```
   |
15 | , six
   |   ^
```
qradiolink:

`agpl3` is a deprecated license, check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/radio/qradiolink/default.nix:56:5:
```
   |
56 |     license = licenses.agpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/radio/qradiolink/default.nix:29:3:
```
   |
29 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

radiotray-ng:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/radiotray-ng/default.nix:94:5:
```
   |
94 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/audio/radiotray-ng/default.nix:64:15:
```
   |
64 |   patches = [ ./no-dl-googletest.patch ];
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

rebar3:

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/tools/build-managers/rebar3/default.nix:116:3:
```
    |
116 |   buildPhase = ''
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/build-managers/rebar3/default.nix:120:3:
```
    |
120 |   installPhase = ''
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

rebar:

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/tools/build-managers/rebar/default.nix:18:3:
```
   |
18 |   buildPhase = "escript bootstrap";
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/build-managers/rebar/default.nix:19:3:
```
   |
19 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

rehex:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/editors/rehex/default.nix:42:5:
```
   |
42 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/editors/rehex/default.nix:22:3:
```
   |
22 |   patchPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md

relxExe:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/beam-modules/rebar3-release.nix:73:5:
```
   |
73 |     meta = {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Package is missing a license

Near pkgs/development/beam-modules/rebar3-release.nix:73:5:
```
   |
73 |     meta = {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
Unused argument: `enableDebugInfo`.
Near pkgs/development/beam-modules/rebar3-release.nix:15:3:
```
   |
15 | , enableDebugInfo ? false
   |   ^
```
rtl_433:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/radio/rtl_433/default.nix:25:5:
```
   |
25 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

sdrangel:

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/development/libraries/qt-5/mkDerivation.nix:25:5:
```
   |
25 |     enableParallelBuilding = args.enableParallelBuilding or true;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md

slade:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/slade/default.nix:20:5:
```
   |
20 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

slic3r:

`agpl3` is a deprecated license, check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/slic3r/default.nix:86:5:
```
   |
86 |     license = licenses.agpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/misc/slic3r/default.nix:15:3:
```
   |
15 |   buildInputs =
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
perl is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/misc/slic3r/default.nix:15:3:
```
   |
15 |   buildInputs =
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
which is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/misc/slic3r/default.nix:15:3:
```
   |
15 |   buildInputs =
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/misc/slic3r/default.nix:48:3:
```
   |
48 |   buildPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/slic3r/default.nix:65:3:
```
   |
65 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

sooperlooper:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/sooperlooper/default.nix:66:5:
```
   |
66 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

spek:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/spek/default.nix:24:5:
```
   |
24 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

springLobby:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/games/spring/springlobby.nix:39:5:
```
   |
39 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/games/spring/springlobby.nix:21:5:
```
   |
21 |     ./revert_58b423e.patch # Allows springLobby to continue using system installed spring until #707 is fixed
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

torchat:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/instant-messengers/torchat/default.nix:33:5:
```
   |
33 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
unzip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/instant-messengers/torchat/default.nix:12:3:
```
   |
12 |   buildInputs = [ python unzip wxPython wrapPython ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/instant-messengers/torchat/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

tsung:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/tsung/default.nix:46:5:
```
   |
46 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/tsung/default.nix:15:3:
```
   |
15 |   buildInputs = [ makeWrapper ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

veracrypt:

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/veracrypt/default.nix:37:3:
```
   |
37 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

welle-io:

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/development/libraries/qt-5/mkDerivation.nix:25:5:
```
   |
25 |     enableParallelBuilding = args.enableParallelBuilding or true;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md

wings:

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/graphics/wings/default.nix:12:3:
```
   |
12 |   patchPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/graphics/wings/default.nix:26:3:
```
   |
26 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

woeusb:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/woeusb/default.nix:56:5:
```
   |
56 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/misc/woeusb/default.nix:16:15:
```
   |
16 |   patches = [ ./remove-workaround.patch ];
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

wxGTK30-gtk3:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/wxwidgets/3.0/default.nix:90:3:
```
   |
90 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Unused argument: `libGLSupported`.
Near pkgs/development/libraries/wxwidgets/3.0/default.nix:5:3:
```
  |
5 | , libGLSupported ? lib.elem stdenv.hostPlatform.system lib.platforms.mesaPlatforms
  |   ^
```
wxGTK30:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/wxwidgets/3.0/default.nix:90:3:
```
   |
90 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Unused argument: `libGLSupported`.
Near pkgs/development/libraries/wxwidgets/3.0/default.nix:5:3:
```
  |
5 | , libGLSupported ? lib.elem stdenv.hostPlatform.system lib.platforms.mesaPlatforms
  |   ^
```
wxmaxima:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/science/math/wxmaxima/default.nix:26:5:
```
   |
26 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

wxsqlite3:

`lgpl2` is a deprecated license, check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/wxsqlite3/default.nix:30:5:
```
   |
30 |     license = [ licenses.lgpl2 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

wxsqliteplus:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/wxsqliteplus/default.nix:35:5:
```
   |
35 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/wxsqliteplus/default.nix:26:3:
```
   |
26 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

wxSVG:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/wxSVG/default.nix:30:5:
```
   |
30 |     license = with licenses; gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

xchm:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/xchm/default.nix:26:5:
```
   |
26 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

xylib:

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/xylib/default.nix:16:5:
```
   |
16 |     license = licenses.lgpl21;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
