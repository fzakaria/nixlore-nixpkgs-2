From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cython: move gdb to checkInputs
Date: Sun, 18 Apr 2021 18:54:18 +0000
Message-ID: <119815.c822041739@nixpkgs.nixlore.dev>
In-Reply-To: <119815@nixpkgs.nixlore.dev>
References: <119815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119815#issuecomment-822041739
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119815` at 957d642a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  833 packages marked as broken and skipped:

- adobe-reader
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- adoptopenjdk-jre-openj9-bin-13
- adoptopenjdk-jre-openj9-bin-14
- adoptopenjdk-openj9-bin-13
- adoptopenjdk-openj9-bin-14
- agdaPackages.iowa-stdlib
- ...

  18715 packages skipped due to time constraints:

- AusweisApp2
- CHOWTapeModel
- DisnixWebService
- EBTKS
- EmptyEpsilon
- Fabric (python38Packages.Fabric)
- MACS2
- MIDIVisualizer
- MMA
- OSCAR
- ...

  46 packages built successfully:

- asciidoctor
- atk (gnome2.atk ,gnome3.atk)
- cairo (gnome2.cairo)
- cryptsetup
- desktop-file-utils
- fontconfig
- fontforge (fontforge-fonttools ,python38Packages.fontforge)
- gd
- gdk-pixbuf
- gi-docgen
- glib (gnome2.glib ,gnome3.glib)
- gtk-doc (gnome2.gtkdoc)
- gnome2.libIDL
- libsoup (gnome2.libsoup)
- pango (gnome2.pango)
- gobject-introspection (gnome3.gobject-introspection)
- gsettings-desktop-schemas (gnome3.gsettings-desktop-schemas)
- vala (gnome3.vala ,vala_0_48)
- gts
- harfbuzz
- hidapi
- json-glib
- lasem
- libfido2
- libpsl
- libqrtr-glib
- libusb1
- lvm2
- perl532Packages.X11Protocol
- python38Packages.PyStemmer
- python38Packages.cython
- python38Packages.ddt
- python38Packages.et_xmlfile
- python38Packages.lxml
- python38Packages.markdown
- python38Packages.pycairo
- python38Packages.pydocstyle
- python38Packages.pygobject3
- python38Packages.pylama
- python38Packages.pyyaml
- python38Packages.snowballstemmer
- python38Packages.sphinx
- shared-mime-info
- systemdMinimal
- xlibsWrapper (xorg.xlibsWrapper)
- xorg.libXft

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/Cython/default.nix:79:0:
```
   |
79 |     description = "An optimising static compiler for both the Python programming language and the extended Cython programming language";
   | ^
```
