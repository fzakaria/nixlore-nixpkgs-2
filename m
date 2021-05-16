From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyqt5: 5.15.2 -> 5.15.4
Date: Sun, 16 May 2021 17:13:38 +0000
Message-ID: <120749.c841846658@nixpkgs.nixlore.dev>
In-Reply-To: <120749@nixpkgs.nixlore.dev>
References: <120749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120749#issuecomment-841846658
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120749` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- hplipWithPlugin_3_18_5
- hplip_3_18_5
- multibootusb
- nagstamon
- python38Packages.skein
- python39Packages.skein
- tribler
- webbrowser

  1 package failed to build:

- koboredux

  159 packages built:

- aj-snapshot
- anki
- ankisyncd
- asymptote
- audiality2
- backintime (backintime-qt)
- cadence
- calibre
- carla
- convertall
- corrscope
- cq-editor
- cura
- curaLulzbot
- dupeguru
- eddy
- electron-cash
- electrum
- electrum-ltc
- faust2jack
- faust2jaqt
- ffado (libffado)
- flent
- frescobaldi
- friture
- giada
- git-annex-metadata-gui
- git-cola
- gmic-qt-krita
- gns3-gui
- gnss-sdr
- gnuradio
- gnuradio3_8
- gnuradio3_8Packages.gnuradio
- gnuradio3_8Packages.limesdr
- gnuradio3_8Packages.osmosdr
- gnuradio3_8Packages.rds
- gnuradioPackages.gnuradio
- hplip
- hplipWithPlugin
- ihaskell
- inkcut
- inkscape-extensions.inkcut
- jack1
- jack2
- jackmix_jack1
- jellyfin-mpv-shim
- kcc
- kmymoney
- koboredux-free
- krita
- krop
- labelImg
- leo-editor
- littlegptracker
- lsp-plugins
- ltc-tools
- luppp
- maestral-gui
- magnetophonDSP.CharacterCompressor
- magnetophonDSP.CompBus
- magnetophonDSP.ConstantDetuneChorus
- magnetophonDSP.LazyLimiter
- magnetophonDSP.MBdistortion
- magnetophonDSP.RhythmDelay
- magnetophonDSP.VoiceOfFaust
- magnetophonDSP.faustCompressors
- magnetophonDSP.pluginUtils
- magnetophonDSP.shelfMultiBand
- manuskript
- mkchromecast
- mnemosyne
- mooSpace
- nanovna-saver
- octavePackages.audio
- onionshare-gui
- openshot-qt
- opensnitch-ui
- persepolis
- picard
- plover.dev
- puddletag
- pulseeffects-legacy
- pulseeffects-pw
- pyspread
- python38Packages.ansible-kernel
- python38Packages.binwalk-full
- python38Packages.enamlx
- python38Packages.jupyter
- python38Packages.lightparam
- python38Packages.mayavi
- python38Packages.poppler-qt5
- python38Packages.pyqt5
- python38Packages.pyqt5_with_qtmultimedia
- python38Packages.pyqt5_with_qtwebkit
- python38Packages.pyqtgraph
- python38Packages.pyqtwebengine
- python38Packages.pywebview
- python38Packages.qimage2ndarray
- python38Packages.qreactor
- python38Packages.qscintilla-qt5
- python38Packages.qtconsole
- python38Packages.quamash
- spyder (python38Packages.spyder)
- python38Packages.spyder_3
- python38Packages.stytra
- python38Packages.uranium
- python38Packages.vega
- python38Packages.weboob
- python38Packages.woob
- python39Packages.ansible-kernel
- python39Packages.binwalk-full
- python39Packages.enamlx
- python39Packages.jupyter
- python39Packages.lightparam
- python39Packages.mayavi
- python39Packages.poppler-qt5
- python39Packages.pyqt5
- python39Packages.pyqt5_with_qtmultimedia
- python39Packages.pyqt5_with_qtwebkit
- python39Packages.pyqtgraph
- python39Packages.pyqtwebengine
- python39Packages.pywebview
- python39Packages.qimage2ndarray
- python39Packages.qreactor
- python39Packages.qscintilla-qt5
- python39Packages.qtconsole
- python39Packages.quamash
- python39Packages.spyder_3
- python39Packages.uranium
- python39Packages.vega
- python39Packages.weboob
- python39Packages.woob
- qarte
- qgis
- qgis-unwrapped
- qnotero
- qpaeq
- qradiolink
- qutebrowser
- rapid-photo-downloader
- retext
- rmview
- scudcloud
- shotcut
- sonic-pi
- soundtracker
- sumorobot-manager
- tambura
- tetraproc
- tiscamera
- tortoisehg
- tuxguitar
- urh
- vimiv-qt
- virtscreen
- vorta
- webcamoid
- webmacs

koboredux fails because it uses `requireFile`
