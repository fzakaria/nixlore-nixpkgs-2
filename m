From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] cairo: add patch for CVE-2020-35492 (PR: #131949)
Date: Thu, 05 Aug 2021 17:11:18 +0000
Message-ID: <132766.c893623840@nixpkgs.nixlore.dev>
In-Reply-To: <132766@nixpkgs.nixlore.dev>
References: <132766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132766#issuecomment-893623840
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132766` at eb65cd3b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  195 packages marked as broken and skipped:

- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- airtame
- ams-lv2
- artyFX
- asymptote
- attract-mode
- autotrace
- betaflight-configurator
- bless
- cassandra_2_1
- cassandra_2_2
- colmapWithCuda
- cura_stable
- deeptools
- devede
- displaycal
- docear
- dockbarx
- dvd-slideshow
- electron_3
- electron_4
- electron_5
- evilvte
- exodus
- ffmpeg_2
- ffmpeg_2_8
- ffmpeg_3
- ffmpeg_3_4
- firestarter
- flamerobin
- forge
- globalplatform
- gmtk
- gnome_mplayer
- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds
- gopro
- gppcscconnectionplugin
- gpshell
- grass
- green-pdfviewer
- gtkd
- hplipWithPlugin_3_16_11
- hplipWithPlugin_3_18_5
- hplip_3_16_11
- hplip_3_18_5
- hydrus
- ib-controller
- ib-tws
- impressive
- invoice2data
- isabelle
- jboss
- jfbpdf
- jfbview
- jre8Plugin
- jrePlugin
- k2pdfopt
- k3d
- keyfinder
- libgroove
- libvmi
- linuxPackages_hardkernel_4_14.akvcam
- linuxPackages_hardkernel_4_14.xpadneo
- linuxPackages_hardkernel_latest.akvcam
- linuxPackages_hardkernel_latest.xpadneo
- linuxPackages_testing_bcachefs.akvcam
- linuxPackages_testing_bcachefs.xpadneo
- loxodo
- luxcorerender
- magma
- mame
- meo
- metamorphose2
- mupdf_1_17
- natron
- nixui
- nvtop
- obs-ndi
- ocropus
- odpdown
- onedrive
- openems
- openrw
- opentsdb
- oraclejdk
- oraclejdk8
- oraclejre
- oraclejre8
- pcsxr
- pdfdiff
- pgadmin
- photoflow
- pig
- plover.stable
- poedit
- polymake
- processing
- pulseeffects-legacy
- pulseeffects-pw
- python38Packages.HTSeq
- python38Packages.caffe
- python38Packages.cnvkit
- python38Packages.dask-gateway
- python38Packages.dask-jobqueue
- python38Packages.dask-ml
- python38Packages.dask-mpi
- python38Packages.dask-xgboost
- python38Packages.datashader
- python38Packages.fipy
- python38Packages.foundationdb51
- python38Packages.foundationdb52
- python38Packages.foundationdb60
- python38Packages.foundationdb61
- python38Packages.foxdot
- python38Packages.ignite
- python38Packages.pycuda
- python38Packages.pygmt
- python38Packages.pynvml
- python38Packages.python-csxcad
- python38Packages.python-openems
- python38Packages.pythonnet
- python38Packages.pytorchWithCuda
- python38Packages.spacy-transformers
- python38Packages.streamz
- python38Packages.stumpy
- python38Packages.tensorflowWithCuda
- python38Packages.textacy
- python39Packages.HTSeq
- python39Packages.caffe
- python39Packages.cnvkit
- python39Packages.dask-gateway
- python39Packages.dask-jobqueue
- python39Packages.dask-mpi
- python39Packages.dask-xgboost
- python39Packages.fipy
- python39Packages.foundationdb51
- python39Packages.foundationdb52
- python39Packages.foundationdb60
- python39Packages.foundationdb61
- python39Packages.foxdot
- python39Packages.ignite
- python39Packages.pycuda
- python39Packages.pygmt
- python39Packages.pynvml
- python39Packages.python-csxcad
- python39Packages.python-openems
- python39Packages.pythonnet
- python39Packages.pytorchWithCuda
- python39Packages.streamz
- python39Packages.tensorflowWithCuda
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light
- qlandkartegt
- qubes-core-vchan-xen
- ring-daemon
- scribus
- sonic-pi
- spark
- split2flac
- spotifywm
- spring
- springLobby
- stepmania
- termplay
- tilix
- tlaps
- torchat
- truvari
- tvheadend
- twinkle
- unetbootin
- unicap
- vbam
- vcs
- winpdb
- wt
- wt3
- wt4
- xfce.xfce4-dockbarx-plugin
- xfce.xfce4_dockbarx_plugin
- xpdf
- yosys-bluespec
- zandronum

  30 packages failed to build:

- libsForQt512.attica <https://gist.github.com/ccefaf909ef74738522af3b8b665d6a2>
- libsForQt512.karchive <https://gist.github.com/b815e96ed9657eef05a25fbd3ee85c0d>
- libsForQt512.kauth <https://gist.github.com/b0c95648c4ac645e8cd9a24be348ac38>
- libsForQt512.kbookmarks <https://gist.github.com/1d20a05eaa0e70a5a04afce1cd53abb8>
- libsForQt512.kcodecs <https://gist.github.com/7569589fe33a16a994ae916c0e6dbe73>
- libsForQt512.kcompletion <https://gist.github.com/7664c7157402bca529e2b918039e49c2>
- libsForQt512.kconfig <https://gist.github.com/14d65d8971df71aa0d2447d69de4cdfc>
- libsForQt512.kconfigwidgets <https://gist.github.com/2002f028af1c6a758655fccdb9fba487>
- libsForQt512.kcoreaddons <https://gist.github.com/5d1dfba47e2533f5755e4ad483187a7a>
- libsForQt512.kcrash <https://gist.github.com/cb094b025c1b212df94c6dc19f233a2c>
- libsForQt512.kdbusaddons <https://gist.github.com/1169d75ebb2b22362aa00ae0e335543c>
- libsForQt512.kdoctools <https://gist.github.com/37ec9a848a83fe7daf7c69193e68910e>
- libsForQt512.kglobalaccel <https://gist.github.com/c64a3b2c8403c4fd4c557016f1afad6b>
- libsForQt512.kguiaddons <https://gist.github.com/7e5fe55dd1729111633ddc5b6697825d>
- libsForQt512.ki18n <https://gist.github.com/f58caa9e6d4bdd4efd13216085b45ed9>
- libsForQt512.kiconthemes <https://gist.github.com/ea8cf19a810fbee3c6bbbcd3393f9a6f>
- libsForQt512.kitemviews <https://gist.github.com/e70fd7d1a55f583031185abdab699a06>
- libsForQt512.kjobwidgets <https://gist.github.com/6ea041b91c2586fc22966841cae2a233>
- libsForQt512.kmbox <https://gist.github.com/d24cb8ae3c281d3a354a17b418cb0f19>
- libsForQt512.kmime <https://gist.github.com/2d27212a4e5dc92786cdc0ec6665d513>
- libsForQt512.knotifications <https://gist.github.com/51e2842f70f288da4ad04e354d55fe2b>
- libsForQt512.kpackage <https://gist.github.com/0954dad66bf4483d1afa9dca15b82966>
- libsForQt512.kplotting <https://gist.github.com/0e89831b6601d32e3dafa8808a7c945d>
- libsForQt512.kservice <https://gist.github.com/54557b4ea00cb5b8c40fa467b92627bc>
- libsForQt512.ktextwidgets <https://gist.github.com/d3b61542cbd185f92c1d4b1bbf10cc04>
- libsForQt512.kwidgetsaddons <https://gist.github.com/44038237921d4b87357fa72956567677>
- libsForQt512.kwindowsystem <https://gist.github.com/6f0dd955a50601de65eed12242aaacde>
- libsForQt512.kxmlgui <https://gist.github.com/972d17c6eb40618caf4b23681f6b4ff0>
- libsForQt512.sonnet <https://gist.github.com/c73efc5a108897feb4f6cfd0c82ae5f8>
- teensyduino <https://gist.github.com/58cd10c7464dd541be38603f0d202240>

  12808 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- EBTKS
- MIDIVisualizer
- R
- SDL_Pango
- SDL_mixer
- a2jmidid
- abcl
- abcm2ps
- ...

  41 packages built successfully:

- openjdk8-bootstrap (adoptopenjdk-hotspot-bin-8)
- cairo (gnome2.cairo)
- gtk3 (gnome.gtk ,gtk3-x11)
- haskellPackages.QuickCheck
- haskellPackages.StateVar
- haskellPackages.base-compat
- haskellPackages.base-orphans
- haskellPackages.blaze-builder
- haskellPackages.call-stack
- haskellPackages.case-insensitive
- haskellPackages.free
- haskellPackages.hashable
- haskellPackages.hslogger
- haskellPackages.hspec-discover
- haskellPackages.http-client
- haskellPackages.http-client-tls
- haskellPackages.kan-extensions
- haskellPackages.memory
- haskellPackages.mime-types
- haskellPackages.monad-control
- haskellPackages.network-bsd
- haskellPackages.network-uri
- haskellPackages.old-locale
- haskellPackages.primitive
- haskellPackages.safe
- haskellPackages.tasty-quickcheck
- haskellPackages.test-framework-hunit
- haskellPackages.th-abstraction
- haskellPackages.th-compat
- haskellPackages.transformers-base
- libinput
- libsForQt512.breeze-icons
- libsForQt512.extra-cmake-modules
- libsForQt512.phonon
- libsForQt512.plasma-wayland-protocols
- libsForQt512.polkit-qt
- qt512.qtsvg (libsForQt512.qtsvg)
- qt512.qttools (libsForQt512.qttools)
- qt512.qtx11extras (libsForQt512.qtx11extras)
- libsForQt514.ki18n
- txtw

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 132766` at eb65cd3b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  116 packages marked as broken and skipped:

- adobe-reader
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- adoptopenjdk-jre-openj9-bin-13
- adoptopenjdk-jre-openj9-bin-14
- adoptopenjdk-openj9-bin-13
- adoptopenjdk-openj9-bin-14
- airtame
- attract-mode
- autotrace
- cassandra_2_1
- cassandra_2_2
- clickshare-csc1
- curaByDagoma
- cura_stable
- displaycal
- docear
- dockbarx
- dvd-slideshow
- electron_3
- electron_4
- electron_5
- epsxe
- erlang_basho_R16B02
- evilvte
- ffmpeg_2
- ffmpeg_2_8
- ffmpeg_3
- ffmpeg_3_4
- globalplatform
- gnash
- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds
- googleearth-pro
- gppcscconnectionplugin
- gpshell
- grass
- green-pdfviewer
- gvisor
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- hplipWithPlugin_3_16_11
- hplipWithPlugin_3_18_5
- hplip_3_16_11
- hplip_3_18_5
- hydrus
- ib-controller
- ib-tws
- impressive
- invoice2data
- javacard-devkit
- jboss
- jfbpdf
- jfbview
- jre8Plugin
- jrePlugin
- k2pdfopt
- keyfinder
- libgroove
- linuxPackages_hardkernel_4_14.akvcam
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_4_14.xpadneo
- linuxPackages_hardkernel_latest.akvcam
- linuxPackages_hardkernel_latest.virtualbox
- linuxPackages_hardkernel_latest.xpadneo
- loxodo
- metamorphose2
- mupdf_1_17
- natron
- obinskit
- ocropus
- odpdown
- openrw
- opentsdb
- oraclejdk
- oraclejdk8
- oraclejre
- oraclejre8
- oven-media-engine
- pcsxr
- pdfdiff
- pdfread
- pgadmin
- pig
- plover.stable
- processing
- riak
- ring-daemon
- scallion
- scribus
- scyther
- spark
- sqldeveloper
- staruml
- stepmania
- termplay
- torchat
- tvheadend
- twinkle
- unicap
- vdrPlugins.vaapidevice
- vdrPlugins.xineliboutput
- winpdb
- xfce.xfce4-dockbarx-plugin
- xfce.xfce4_dockbarx_plugin
- xpdf

  33 packages failed to build:

- libsForQt512.attica <https://gist.github.com/f1d13e50ef0204cce6db0a6aad4f1dba>
- libsForQt512.karchive <https://gist.github.com/b447a43625ea8b5f078d40789799bbef>
- libsForQt512.kauth <https://gist.github.com/ecab4899ed3745c40997a5a23f6f2e1a>
- libsForQt512.kbookmarks <https://gist.github.com/007c8512e13ce1798ab36e4f33670faa>
- libsForQt512.kcodecs <https://gist.github.com/ae9659b53c438eaca16834b94c3c3641>
- libsForQt512.kcompletion <https://gist.github.com/3775b138b1aff469ecf302d4575bf6a2>
- libsForQt512.kconfig <https://gist.github.com/ca62b21025b17bd3df019e69e6bf3d41>
- libsForQt512.kconfigwidgets <https://gist.github.com/623ddbdd0363ee4f2ef6194f0d40ab64>
- libsForQt512.kcoreaddons <https://gist.github.com/3b35935c97c984afa6fc2dc3d63254cf>
- libsForQt512.kcrash <https://gist.github.com/be971fb2f5cc8be9bf025daa7131e33d>
- libsForQt512.kdbusaddons <https://gist.github.com/a94503f88dc3547a227c70663cb583e9>
- libsForQt512.kdoctools <https://gist.github.com/0d37e8615153b4f53a4d3fa213df0777>
- libsForQt512.kemoticons <https://gist.github.com/9ca681d976af2be8e262b6be18749423>
- libsForQt512.kglobalaccel <https://gist.github.com/c22b5d3b4f2ca5a4307e41472e5fd705>
- libsForQt512.kguiaddons <https://gist.github.com/7fd0656b09a44350e2b18898949502eb>
- libsForQt512.ki18n <https://gist.github.com/9c5458b8984446c57c3dc9148cb3007f>
- libsForQt512.kiconthemes <https://gist.github.com/b9a5c5f42cce8f663b65812210b5298d>
- libsForQt512.kitemmodels <https://gist.github.com/026736c401659567b91438e85ef8c06f>
- libsForQt512.kitemviews <https://gist.github.com/8aba7ab2c2d190ed592696ab32844f4a>
- libsForQt512.kjobwidgets <https://gist.github.com/7da07094588a4aa74e864f9f66b42231>
- libsForQt512.kmbox <https://gist.github.com/d23b56d55ce7aa3092d50de38aebb9cb>
- libsForQt512.kmime <https://gist.github.com/9d679dd3f25d6387871b0eb30a3dad31>
- libsForQt512.knotifications <https://gist.github.com/d0d719dd9dbc2dbb0ba058614f12fc4a>
- libsForQt512.kpackage <https://gist.github.com/57d0e93ef2c9b766d1f7c79852a77032>
- libsForQt512.kplotting <https://gist.github.com/ad43f918f77851ce779e39341adec5b4>
- libsForQt512.kservice <https://gist.github.com/3ff009716922c60801a415797c26582c>
- libsForQt512.ktextwidgets <https://gist.github.com/941a552ba6e4164c748f8592236ca3b9>
- libsForQt512.kwallet <https://gist.github.com/8c08e59b835cb56f5f6789125b411cbe>
- libsForQt512.kwidgetsaddons <https://gist.github.com/bf9a21c627c2267a45aacb94f931d87f>
- libsForQt512.kwindowsystem <https://gist.github.com/06811338d350c69c70b044e21c908ffe>
- libsForQt512.kxmlgui <https://gist.github.com/d5fd9a6fe9177456728555986274a332>
- libsForQt512.prison <https://gist.github.com/c2c4bd73f2198801bb498db266a96871>
- libsForQt512.sonnet <https://gist.github.com/689da922b8b694d8372c64f82e50ac8b>

  13919 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- EBTKS
- MIDIVisualizer
- OSCAR
- R
- SDL_Pango
- Sylk
- _1password-gui
- a2jmidid
- ...

  53 packages built successfully:

- SDL_mixer
- avocode
- cairo (gnome2.cairo)
- gdk-pixbuf
- gsettings-desktop-schemas (gnome.gsettings-desktop-schemas)
- libgudev (gnome.libgudev)
- libsoup (gnome.libsoup)
- harfbuzz
- haskellPackages.HUnit
- haskellPackages.aeson-pretty
- haskellPackages.async
- haskellPackages.attoparsec
- haskellPackages.base-compat
- haskellPackages.base-orphans
- haskellPackages.base64-bytestring
- haskellPackages.blaze-html
- haskellPackages.case-insensitive
- haskellPackages.conduit-extra
- haskellPackages.errors
- haskellPackages.file-embed
- haskellPackages.hslua-module-path
- haskellPackages.primitive
- haskellPackages.tasty-lua
- haskellPackages.text-conversions
- haskellPackages.transformers-base
- haskellPackages.transformers-compat
- haskellPackages.typed-process
- haskellPackages.xml-conduit
- json-glib
- libsForQt512.breeze-icons
- libsForQt512.extra-cmake-modules
- libsForQt512.libdbusmenu
- libsForQt512.phonon
- libsForQt512.plasma-wayland-protocols
- qt512.qtquickcontrols (libsForQt512.qtquickcontrols)
- qt512.qtspeech (libsForQt512.qtspeech)
- qt512.qttranslations (libsForQt512.qttranslations)
- qt512.qtwayland (libsForQt512.qtwayland)
- qt512.qtx11extras (libsForQt512.qtx11extras)
- qt512.wrapQtAppsHook (libsForQt512.wrapQtAppsHook)
- qt514.wrapQtAppsHook (libsForQt514.wrapQtAppsHook)
- lv2
- openslide
- perl530Packages.CairoGObject
- python38Packages.dbus-python
- python38Packages.jeepney
- python38Packages.keyring
- python38Packages.trio
- sratom
- sublime3-dev (sublime3Packages.sublime3-dev)
- txtw
- verifast
- vivaldi

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/cairo/default.nix:113:3:
```
    |
113 |   meta = with lib; {
    |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
