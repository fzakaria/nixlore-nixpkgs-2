From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3Packages.sip: 5.5.0 -> 6.1.1, pythonPackages.pyqt5: 5.15.2 -> 5.15.4, python3Packages.pyqt-builder: 1.6.0 -> 1.10.1
Date: Mon, 17 May 2021 16:44:14 +0000
Message-ID: <123378.c842474064@nixpkgs.nixlore.dev>
In-Reply-To: <123378@nixpkgs.nixlore.dev>
References: <123378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123378#issuecomment-842474064
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123378` at 48582996 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- asymptote
- giada
- hplipWithPlugin_3_18_5
- hplip_3_18_5
- multibootusb
- nagstamon
- pulseeffects-legacy
- pulseeffects-pw
- python38Packages.skein
- python39Packages.skein
- ...

  1 package failed to build:

- onionshare-gui <https://gist.github.com/975c28db75bdd1dbadd7adc95eead4b4>

  58 packages skipped due to time constraints:

- carla
- cq-editor
- electrum
- electrum-ltc
- gmic-qt-krita
- gns3-gui
- gnss-sdr
- gnuradio
- gnuradio3_8
- gnuradio3_8Packages.gnuradio
- ...

  82 packages built successfully:

- aj-snapshot
- anki
- ankisyncd
- audiality2
- backintime (backintime-qt)
- calibre
- convertall
- corrscope
- cura
- curaLulzbot
- dupeguru
- eddy
- electron-cash
- faust2jack
- faust2jaqt
- ffado (libffado)
- flent
- frescobaldi
- friture
- git-annex-metadata-gui
- git-cola
- hplip
- inkcut
- jack1
- jack2
- jackmix_jack1
- kcc
- krop
- labelImg
- littlegptracker
- ltc-tools
- luppp
- maestral-gui
- manuskript
- mkchromecast
- mnemosyne
- nanovna-saver
- octavePackages.audio
- opensnitch-ui
- persepolis
- puddletag
- pyspread
- python38Packages.ansible-kernel
- python38Packages.binwalk-full
- python38Packages.enamlx
- python38Packages.jupyter
- python38Packages.lightparam
- python38Packages.mayavi
- python38Packages.poppler-qt5
- python38Packages.pyqt-builder
- python38Packages.pyqt5
- python38Packages.pyqtgraph
- python38Packages.pyqtwebengine
- python38Packages.qimage2ndarray
- python38Packages.qreactor
- python38Packages.qscintilla-qt5
- python38Packages.qtconsole
- python38Packages.quamash
- python38Packages.sip
- spyder (python38Packages.spyder)
- python38Packages.spyder_3
- python38Packages.stytra
- python38Packages.uranium
- python38Packages.vega
- python38Packages.weboob
- python38Packages.woob
- python39Packages.pyqt-builder
- python39Packages.sip
- qnotero
- qpaeq
- qutebrowser
- rapid-photo-downloader
- retext
- rmview
- soundtracker
- tetraproc
- tortoisehg
- urh
- vimiv-qt
- virtscreen
- vorta
- webmacs

  5 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyqt-builder/default.nix:20:3:
```
   |
20 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/qscintilla-qt5/default.nix:52:0:
```
   |
52 |     description = "A Python binding to QScintilla, Qt based text editing control";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyqtwebengine/default.nix:64:3:
```
   |
64 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pyqt/5.x.nix:162:5:
```
    |
162 |     license     = licenses.gpl3;
    |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pyqtwebengine/default.nix:67:5:
```
   |
67 |     license     = licenses.gpl3;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 123378` at 48582996 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- hplipWithPlugin_3_18_5
- hplip_3_18_5
- multibootusb
- nagstamon
- python38Packages.skein
- python39Packages.skein
- tribler
- webbrowser

  76 packages skipped due to time constraints:

- asymptote
- carla
- cq-editor
- electrum
- electrum-ltc
- giada
- gmic-qt-krita
- gns3-gui
- gnss-sdr
- gnuradio
- ...

  89 packages built successfully:

- aj-snapshot
- anki
- ankisyncd
- audiality2
- backintime (backintime-qt)
- cadence
- calibre
- convertall
- corrscope
- cura
- curaLulzbot
- dupeguru
- eddy
- electron-cash
- faust2jack
- faust2jaqt
- ffado (libffado)
- flent
- frescobaldi
- friture
- git-annex-metadata-gui
- git-cola
- inkcut
- inkscape-extensions.inkcut
- jack1
- jack2
- jackmix_jack1
- kcc
- krop
- labelImg
- leo-editor
- littlegptracker
- ltc-tools
- luppp
- maestral-gui
- magnetophonDSP.CharacterCompressor
- magnetophonDSP.ConstantDetuneChorus
- magnetophonDSP.MBdistortion
- manuskript
- mkchromecast
- mnemosyne
- nanovna-saver
- octavePackages.audio
- onionshare-gui
- opensnitch-ui
- persepolis
- puddletag
- pyspread
- python38Packages.ansible-kernel
- python38Packages.enamlx
- python38Packages.jupyter
- python38Packages.lightparam
- python38Packages.mayavi
- python38Packages.poppler-qt5
- python38Packages.pyqt-builder
- python38Packages.pyqt5
- python38Packages.pyqtgraph
- python38Packages.pyqtwebengine
- python38Packages.qimage2ndarray
- python38Packages.qreactor
- python38Packages.qscintilla-qt5
- python38Packages.qtconsole
- python38Packages.quamash
- python38Packages.sip
- spyder (python38Packages.spyder)
- python38Packages.spyder_3
- python38Packages.stytra
- python38Packages.uranium
- python38Packages.vega
- python38Packages.weboob
- python38Packages.woob
- python39Packages.pyqt-builder
- python39Packages.sip
- qnotero
- qpaeq
- qutebrowser
- rapid-photo-downloader
- retext
- rmview
- soundtracker
- sumorobot-manager
- tetraproc
- tortoisehg
- tuxguitar
- urh
- vimiv-qt
- virtscreen
- vorta
- webmacs

  5 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyqt-builder/default.nix:20:3:
```
   |
20 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/qscintilla-qt5/default.nix:52:0:
```
   |
52 |     description = "A Python binding to QScintilla, Qt based text editing control";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pyqt/5.x.nix:162:5:
```
    |
162 |     license     = licenses.gpl3;
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyqtwebengine/default.nix:64:3:
```
   |
64 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pyqtwebengine/default.nix:67:5:
```
   |
67 |     license     = licenses.gpl3;
   |     ^
```
