From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] mate: update packages
Date: Fri, 02 Apr 2021 22:57:34 +0000
Message-ID: <118367.c812746783@nixpkgs.nixlore.dev>
In-Reply-To: <118367@nixpkgs.nixlore.dev>
References: <118367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118367#issuecomment-812746783
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118367` at 538f4509 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages skipped due to time constraints:

- cinnamon.cinnamon-screensaver
- mate.caja-extensions
- mate.mate-utils
- plata-theme

  38 packages built successfully:

- blueberry
- cinnamon.cinnamon-common
- cinnamon.cinnamon-session
- cinnamon.cjs
- cinnamon.nemo
- cinnamon.warpinator
- cinnamon.xapps
- cinnamon.xviewer
- mate.atril
- mate.caja
- mate.engrampa
- mate.eom
- mate.marco
- mate.mate-applets
- mate.mate-calc
- mate.mate-control-center
- mate.mate-indicator-applet
- mate.mate-media
- mate.mate-netbook
- mate.mate-notification-daemon
- mate.mate-panel
- mate.mate-power-manager
- mate.mate-screensaver
- mate.mate-sensors-applet
- mate.mate-session-manager
- mate.mate-settings-daemon
- mate.mate-system-monitor
- mate.mate-themes
- mate.mate-tweak
- mate.mate-user-share
- mate.mozo
- mate.pluma
- mate.python-caja
- python38Packages.xapp
- python39Packages.xapp
- xed-editor
- xmonad_log_applet_mate
- xplayer

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/desktops/mate/mate-tweak/default.nix:84:0:
```
   |
84 |     description = "Tweak tool for the MATE Desktop";
   | ^
```
--------

Result of `nixpkgs-review pr 118367` at 538f4509 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages skipped due to time constraints:

- cinnamon.cinnamon-screensaver
- mate.caja-dropbox
- mate.caja-extensions
- mate.caja-with-extensions
- mate.mate-utils
- plata-theme

  39 packages built successfully:

- blueberry
- cinnamon.cinnamon-common
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-session
- cinnamon.cjs
- cinnamon.nemo
- cinnamon.warpinator
- cinnamon.xapps
- cinnamon.xviewer
- mate.atril
- mate.caja
- mate.engrampa
- mate.eom
- mate.marco
- mate.mate-applets
- mate.mate-calc
- mate.mate-control-center
- mate.mate-indicator-applet
- mate.mate-media
- mate.mate-netbook
- mate.mate-notification-daemon
- mate.mate-panel
- mate.mate-power-manager
- mate.mate-screensaver
- mate.mate-sensors-applet
- mate.mate-session-manager
- mate.mate-settings-daemon
- mate.mate-system-monitor
- mate.mate-themes
- mate.mate-tweak
- mate.mate-user-share
- mate.mozo
- mate.pluma
- mate.python-caja
- python38Packages.xapp
- python39Packages.xapp
- xed-editor
- xmonad_log_applet_mate
- xplayer

  29 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/mate/mate-panel/default.nix:47:5:
```
   |
47 |     license = with licenses; [ gpl2 lgpl2 ];
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/desktops/mate/caja-dropbox/default.nix:18:5:
```
   |
18 |     (substituteAll {
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/mate/mate-session-manager/default.nix:57:5:
```
   |
57 |     license = with licenses; [ gpl2 lgpl2 ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/desktops/mate/mate-power-manager/default.nix:42:5:
```
   |
42 |     license = licenses.gpl3;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/mate/engrampa/default.nix:40:5:
```
   |
40 |     license = lib.licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/mate/mate-session-manager/default.nix:57:5:
```
   |
57 |     license = with licenses; [ gpl2 lgpl2 ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/desktops/mate/mate-netbook/default.nix:40:5:
```
   |
40 |     license = with licenses; [ gpl3 lgpl2Plus ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/mate/atril/default.nix:76:5:
```
   |
76 |     license = licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/mate/mate-control-center/default.nix:58:5:
```
   |
58 |     license = licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/mate/caja/default.nix:41:5:
```
   |
41 |     license = with lib.licenses; [ gpl2 lgpl2 ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/mate/caja/default.nix:41:5:
```
   |
41 |     license = with lib.licenses; [ gpl2 lgpl2 ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/mate/eom/default.nix:40:5:
```
   |
40 |     license = lib.licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/mate/marco/default.nix:36:5:
```
   |
36 |     license = [ licenses.gpl2 ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/mate/caja-extensions/default.nix:41:5:
```
   |
41 |     license = licenses.gpl2;
   |     ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'TryExec=mate-session' doesn't match anything in file '/nix/store/ksnlq416sg28n3m19ph1yrl09wk76vbr-mate-session-manager-1.24.2/share/xsessions/mate.desktop'
Near pkgs/desktops/mate/mate-session-manager/default.nix:55:0:
```
   |
55 |     description = "MATE Desktop session manager";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/mate/caja-with-extensions/default.nix:11:10:
```
   |
11 |   inherit caja;
   |          ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/desktops/mate/caja/default.nix:29:5:
```
   |
29 |     ./caja-extension-dirs.patch
   |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/desktops/mate/caja-with-extensions/default.nix:11:10:
```
   |
11 |   inherit caja;
   |          ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/desktops/mate/mate-settings-daemon/default.nix:46:5:
```
   |
46 |     license = with licenses; [ gpl2 lgpl21 ];
   |     ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/desktops/mate/mate-tweak/default.nix:84:0:
```
   |
84 |     description = "Tweak tool for the MATE Desktop";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/mate/pluma/default.nix:38:5:
```
   |
38 |     license = lib.licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/desktops/mate/mate-themes/default.nix:35:5:
```
   |
35 |     license = lib.licenses.lgpl21;
   |     ^
```
- warning: unused-argument

Unused argument: `mateUpdateScript`.
Near pkgs/desktops/mate/caja-with-extensions/default.nix:1:86:
```
  |
1 | { stdenv, lib, makeWrapper, caja-extensions, caja, extensions ? [ caja-extensions ], mateUpdateScript }:
  |                                                                                      ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/desktops/mate/caja-dropbox/default.nix:51:5:
```
   |
51 |     license = with licenses; [ gpl3 cc-by-nd-30 ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/mate/mate-panel/default.nix:47:5:
```
   |
47 |     license = with licenses; [ gpl2 lgpl2 ];
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/desktops/mate/caja-with-extensions/default.nix:13:3:
```
   |
13 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/mate/mate-notification-daemon/default.nix:36:5:
```
   |
36 |     license = licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/mate/mate-settings-daemon/default.nix:46:5:
```
   |
46 |     license = with licenses; [ gpl2 lgpl21 ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/desktops/mate/mate-media/default.nix:35:5:
```
   |
35 |     license = licenses.gpl3;
   |     ^
```
