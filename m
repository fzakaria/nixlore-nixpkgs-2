From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1.{vaapi,gst-editing-services}: support cross compilation
Date: Sat, 15 Apr 2023 12:10:09 +0000
Message-ID: <225664.r1386443951@nixpkgs.nixlore.dev>
In-Reply-To: <225664@nixpkgs.nixlore.dev>
References: <225664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225664#pullrequestreview-1386443951
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The changes look sensible to me and builds for me native x86_64-linux and cross (with #225977) to aarch64-linux. There seems to be no regressions for dependent packages (the 1 failure below is also reproducible on master)

---

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- hqplayerd

  62 packages built:

- anki
- anki.dist
- anki.doc
- anki.man
- beamerpresenter
- beamerpresenter-poppler
- calibre
- dino
- fractal
- gnome-network-displays
- gnome.rygel
- gnome.rygel.dev
- gst_all_1.gst-editing-services
- gst_all_1.gst-editing-services.dev
- gst_all_1.gst-vaapi
- gst_all_1.gst-vaapi.dev
- hydrus
- hydrus.doc
- jami
- khoj
- khoj.dist
- maestral-gui
- maestral-gui.dist
- mapmap
- mediaelch-qt6
- mnemosyne
- mnemosyne.dist
- nanovna-saver
- nanovna-saver.dist
- olive-editor
- picard
- picard.dist
- pitivi
- python310Packages.pyqt6
- python310Packages.pyqt6-charts
- python310Packages.pyqt6-charts.dist
- python310Packages.pyqt6-webengine
- python310Packages.pyqt6-webengine.dev
- python310Packages.pyqt6-webengine.dist
- python310Packages.pyqt6.dev
- python310Packages.pyqt6.dist
- python311Packages.pyqt6
- python311Packages.pyqt6-charts
- python311Packages.pyqt6-charts.dist
- python311Packages.pyqt6-webengine
- python311Packages.pyqt6-webengine.dev
- python311Packages.pyqt6-webengine.dist
- python311Packages.pyqt6.dev
- python311Packages.pyqt6.dist
- qmmp
- qt6.full
- qt6.qt3d
- qt6.qt3d.dev
- qt6.qtmultimedia
- qt6.qtmultimedia.dev
- qt6.qtspeech
- qt6.qtspeech.dev
- qutebrowser-qt6
- qutebrowser-qt6.dist
- retext
- retext.dist
- stellarium

Reviewed-by: lilyinstarlight <lilyinstarlight@users.noreply.github.com>
