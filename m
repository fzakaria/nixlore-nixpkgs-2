From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: add patch for CVE-2021-3781
Date: Sat, 11 Sep 2021 06:16:12 +0000
Message-ID: <137343.c917350357@nixpkgs.nixlore.dev>
In-Reply-To: <137343@nixpkgs.nixlore.dev>
References: <137343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137343#issuecomment-917350357
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137343` at 79eed79c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  22 packages marked as broken and skipped:

- autotrace
- cassandra_2_1
- cassandra_2_2
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.osmosdr
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- impressive
- k2pdfopt
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- mfcl8690cdwcupswrapper
- odpdown
- opentsdb
- pig
- scribus
- spark
- unifi-video

  2 packages failed to build:

- python38Packages.descartes <https://gist.github.com/5571e2bcb22b2f0ef307ab929ae63e3f>
- python39Packages.descartes <https://gist.github.com/45e3b40bb18329fae2126c17e0400f33>

  2204 packages skipped due to time constraints:

- DisnixWebService
- R
- abcl
- adafruit-ampy
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- afterstep
- akira-unstable
- alerta-server
- alloy (alloy5)
- ...

  184 packages built successfully:

- anki
- apksigner
- apktool
- canon-cups-ufr2
- cnijfilter_4_00
- djvu2pdf
- fltk (fltk13)
- fop
- fstrcmp
- ghostscript (ghostscriptX)
- gjs (gnome.gjs)
- gnome.gnome-clocks
- gtksourceview (gnome.gtksourceview ,gtksourceview3 ,xfce.gtksourceview)
- gtksourceview4 (gnome.gtksourceview4)
- libdazzle (gnome.libdazzle)
- gradle (gradle_7)
- graph-cli
- graphicsmagick
- graphicsmagick-imagemagick-compat
- hll2390dw-cups
- image-analyzer
- jre8
- krop
- latex2html
- liberation_ttf (liberation_ttf_v2)
- libhandy
- libspectre
- mfc9140cdncupswrapper
- mfc9140cdnlpr
- mfcl2720dwcupswrapper
- mfcl2720dwlpr
- mfcl2740dwcupswrapper
- mfcl2740dwlpr
- mfcl3770cdwcupswrapper
- mfcl3770cdwlpr
- mitscheme
- mitschemeX11
- obsidian
- pdf-redact-tools
- pdf2odt
- pdfsandwich
- python38Packages.azure-core
- python38Packages.azure-storage-blob
- python38Packages.colorcet
- python38Packages.dufte
- python38Packages.factory_boy
- python38Packages.flametree
- python38Packages.flask
- python38Packages.flask-limiter
- python38Packages.flask-restful
- python38Packages.flask_sqlalchemy
- python38Packages.fsspec
- python38Packages.google-api-core
- python38Packages.google-auth
- python38Packages.google-auth-oauthlib
- python38Packages.google-cloud-core
- python38Packages.google-cloud-iam
- python38Packages.google-cloud-kms
- python38Packages.google-cloud-storage
- python38Packages.google-cloud-testutils
- python38Packages.google-resumable-media
- python38Packages.holoviews
- python38Packages.httpbin
- python38Packages.httpcore
- python38Packages.httplib2
- python38Packages.httpretty
- python38Packages.httpx
- python38Packages.ipykernel
- python38Packages.ipympl
- python38Packages.ipython
- python38Packages.ipyvue
- python38Packages.ipyvuetify
- python38Packages.ipywidgets
- python38Packages.jupyter_client
- python38Packages.jupyter_core
- python38Packages.librosa
- python38Packages.lightparam
- python38Packages.matplotlib
- python38Packages.matplotlib-inline
- python38Packages.memory_profiler
- python38Packages.monty
- python38Packages.msrest
- python38Packages.nbconvert
- python38Packages.nbformat
- python38Packages.notebook
- python38Packages.oauth2client
- python38Packages.persim
- python38Packages.pydantic
- python38Packages.pyls-spyder
- python38Packages.pyspice
- python38Packages.pytest-httpbin
- python38Packages.pytest-httpx
- python38Packages.pytest-mpl
- python38Packages.pytest-randomly
- python38Packages.pytest-regressions
- python38Packages.pytest-vcr
- python38Packages.python-dotenv
- python38Packages.python-lsp-server
- python38Packages.qtconsole
- python38Packages.seaborn
- python38Packages.spyder-kernels
- python38Packages.tadasets
- python38Packages.uvicorn
- python38Packages.vcrpy
- python38Packages.vidstab
- python38Packages.widgetsnbextension
- python38Packages.zeep
- python39Packages.androguard
- python39Packages.azure-core
- python39Packages.azure-storage-blob
- python39Packages.colorcet
- python39Packages.dask
- python39Packages.dufte
- python39Packages.factory_boy
- python39Packages.flametree
- python39Packages.flask
- python39Packages.flask-limiter
- python39Packages.flask-restful
- python39Packages.flask_sqlalchemy
- python39Packages.fonttools
- python39Packages.fsspec
- python39Packages.google-api-core
- python39Packages.google-auth
- python39Packages.google-auth-oauthlib
- python39Packages.google-cloud-core
- python39Packages.google-cloud-iam
- python39Packages.google-cloud-kms
- python39Packages.google-cloud-storage
- python39Packages.google-cloud-testutils
- python39Packages.google-resumable-media
- python39Packages.holoviews
- python39Packages.httpbin
- python39Packages.httpcore
- python39Packages.httplib2
- python39Packages.httpretty
- python39Packages.httpx
- python39Packages.ipykernel
- python39Packages.ipympl
- python39Packages.ipython
- python39Packages.ipyvue
- python39Packages.ipyvuetify
- python39Packages.ipywidgets
- python39Packages.jupyter
- python39Packages.jupyter_client
- python39Packages.jupyter_console
- python39Packages.jupyter_core
- python39Packages.lightparam
- python39Packages.matplotlib
- python39Packages.matplotlib-inline
- python39Packages.memory_profiler
- python39Packages.monty
- python39Packages.mpldatacursor
- python39Packages.msrest
- python39Packages.nbconvert
- python39Packages.nbformat
- python39Packages.notebook
- python39Packages.oauth2client
- python39Packages.persim
- python39Packages.phik
- python39Packages.pydantic
- python39Packages.pyspice
- python39Packages.pytest-httpbin
- python39Packages.pytest-httpx
- python39Packages.pytest-mpl
- python39Packages.pytest-randomly
- python39Packages.pytest-regressions
- python39Packages.pytest-vcr
- python39Packages.python-dotenv
- python39Packages.python-lsp-server
- python39Packages.qtconsole
- python39Packages.scapy
- python39Packages.seaborn
- python39Packages.tadasets
- python39Packages.uvicorn
- python39Packages.vcrpy
- python39Packages.widgetsnbextension
- python39Packages.zeep
- rubyPackages.mini_magick (rubyPackages_2_7.mini_magick)
- rubyPackages_2_6.mini_magick
- rubyPackages_3_0.mini_magick
- samsung-unified-linux-driver_4_00_39
- scfbuild
- sysprof
- xvfb-run

  5 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, please check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/misc/ghostscript/default.nix:140:5:
```
    |
140 |     license = lib.licenses.agpl3;
    |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/misc/ghostscript/default.nix:53:5:
```
   |
53 |     ./urw-font-files.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/misc/ghostscript/default.nix:48:5:
```
   |
48 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/misc/ghostscript/default.nix:54:5:
```
   |
54 |     ./doc-no-ref.diff
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/misc/ghostscript/default.nix:44:5:
```
   |
44 |     (fetchpatch {
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
