From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdrangel: fix darwin build
Date: Thu, 16 Mar 2023 23:19:34 +0000
Message-ID: <220893.c1472886948@nixpkgs.nixlore.dev>
In-Reply-To: <220893@nixpkgs.nixlore.dev>
References: <220893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220893#issuecomment-1472886948
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 220893` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  29 packages marked as broken and skipped:

- caffeWithCuda
- caffeWithCuda.bin
- gimp-with-plugins
- jellyfin-mpv-shim
- jellyfin-mpv-shim.dist
- libsForQt5.alkimia
- libsForQt5.falkon
- libsForQt5.tokodon
- lightly-qt
- patray
- patray.dist
- plasma5Packages.alkimia
- plasma5Packages.falkon
- plasma5Packages.tokodon
- python310Packages.bpycv
- python310Packages.bpycv.dist
- python310Packages.caffe
- python310Packages.caffe.bin
- python310Packages.caffeWithCuda
- python310Packages.caffeWithCuda.bin
- python310Packages.mask-rcnn
- python310Packages.mask-rcnn.dist
- python310Packages.pywebview
- python310Packages.pywebview.dist
- python311Packages.pywebview
- python311Packages.pywebview.dist
- streamdeck-ui
- streamdeck-ui.dist
- subsurface

  24 packages failed to build:

- PageEdit
- frescobaldi
- frescobaldi.dist
- mellowplayer
- merkaartor
- napari (python310Packages.napari)
- napari.dist (python310Packages.napari.dist)
- onionshare-gui
- onionshare-gui.dist
- python-qt
- python310Packages.magicgui
- python310Packages.magicgui.dist
- python310Packages.napari-npe2
- python310Packages.napari-npe2.dist
- python310Packages.optuna
- python310Packages.optuna.dist
- python310Packages.stytra
- python310Packages.stytra.dist
- qsyncthingtray
- qutebrowser
- qutebrowser.dist
- sl1-to-photon
- tumpa
- tumpa.dist

  67 packages built:

- anki
- anki.doc
- anki.man
- aptdec
- caffe
- caffe.bin
- cm256cc
- dab_lib
- dsdcc
- easyocr (python310Packages.easyocr)
- easyocr.dist (python310Packages.easyocr.dist)
- ghostwriter
- gimpPlugins.gmic
- gmic-qt
- hydrus
- hydrus.doc
- qt5.qtspeech (libsForQt5.qtspeech)
- qt5.qtspeech.dev (libsForQt5.qtspeech.dev)
- qt5.qtwebengine (libsForQt5.qtwebengine)
- qt5.qtwebengine.bin (libsForQt5.qtwebengine.bin)
- qt5.qtwebengine.dev (libsForQt5.qtwebengine.dev)
- qt5.qtwebview (libsForQt5.qtwebview)
- qt5.qtwebview.bin (libsForQt5.qtwebview.bin)
- qt5.qtwebview.dev (libsForQt5.qtwebview.dev)
- mindforger
- mnemosyne
- mnemosyne.dist
- mxnet
- opencv3 (opencv3WithoutCuda)
- openshot-qt
- openshot-qt.dist
- python310Packages.dremel3dpy
- python310Packages.dremel3dpy.dist
- python310Packages.imagecorruptions
- python310Packages.imagecorruptions.dist
- python310Packages.imantics
- python310Packages.imantics.dist
- python310Packages.imutils
- python310Packages.imutils.dist
- python310Packages.mxnet
- python310Packages.mxnet.dist
- python310Packages.opencv3
- python310Packages.pyqtwebengine
- python310Packages.pyqtwebengine.dev
- python310Packages.pyqtwebengine.dist
- python310Packages.vidstab
- python310Packages.vidstab.dist
- python311Packages.imantics
- python311Packages.imantics.dist
- python311Packages.imutils
- python311Packages.imutils.dist
- python311Packages.mxnet
- python311Packages.mxnet.dist
- python311Packages.opencv3
- python311Packages.pyqtwebengine
- python311Packages.pyqtwebengine.dev
- python311Packages.pyqtwebengine.dist
- python311Packages.vidstab
- python311Packages.vidstab.dist
- sdrangel
- serialdv
- sgp4
- vivisect
- vivisect.dist
- waifu2x-converter-cpp
- webmacs
- webmacs.dist
