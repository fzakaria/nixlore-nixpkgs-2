From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sip_5: add `platform_tag` attribute
Date: Wed, 28 Apr 2021 15:35:47 +0000
Message-ID: <121036.c828555858@nixpkgs.nixlore.dev>
In-Reply-To: <121036@nixpkgs.nixlore.dev>
References: <121036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121036#issuecomment-828555858
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121036` at 89404a43 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- ihaskell
- multibootusb
- nagstamon
- python38Packages.skein
- python39Packages.skein
- tribler
- webbrowser

  2 packages failed to build:

- python38Packages.mayavi <https://gist.github.com/c63768c6c67b8a0d30e3b31200b4682b>
- retext <https://gist.github.com/c326dbca6a44dc800e89f1e6d1491148>

  74 packages skipped due to time constraints:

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

  87 packages built successfully:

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
- python38Packages.binwalk-full
- python38Packages.enamlx
- python38Packages.jupyter
- python38Packages.lightparam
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
- python38Packages.sip_5
- spyder (python38Packages.spyder)
- python38Packages.spyder_3
- python38Packages.stytra
- python38Packages.uranium
- python38Packages.vega
- python38Packages.weboob
- python38Packages.woob
- python39Packages.pyqt-builder
- python39Packages.sip_5
- qnotero
- qpaeq
- qutebrowser
- rapid-photo-downloader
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

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/applications/misc/calibre/default.nix:2:3:
```
  |
2 | , stdenv
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121036` at 89404a43 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- asymptote
- giada
- multibootusb
- nagstamon
- pulseeffects-legacy
- pulseeffects-pw
- python38Packages.skein
- python39Packages.skein
- sonic-pi
- tribler

  1 package failed to build:

- retext <https://gist.github.com/01b8602afb23907892ff5a908020406d>

  59 packages skipped due to time constraints:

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

  81 packages built successfully:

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
- onionshare-gui
- opensnitch-ui
- persepolis
- puddletag
- pyspread
- python38Packages.ansible-kernel
- python38Packages.binwalk-full
- python38Packages.enamlx
- python38Packages.jupyter
- python38Packages.lightparam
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
- python38Packages.sip_5
- spyder (python38Packages.spyder)
- python38Packages.spyder_3
- python38Packages.stytra
- python38Packages.uranium
- python38Packages.vega
- python38Packages.weboob
- python38Packages.woob
- python39Packages.pyqt-builder
- python39Packages.sip_5
- qnotero
- qpaeq
- qutebrowser
- rapid-photo-downloader
- rmview
- soundtracker
- tetraproc
- tortoisehg
- urh
- vimiv-qt
- virtscreen
- vorta
- webmacs

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
