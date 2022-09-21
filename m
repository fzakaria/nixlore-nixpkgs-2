From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: Upgrade tesseract; python3Packages.ocrmypdf: Upgrade tesseract
Date: Wed, 21 Sep 2022 22:23:22 +0000
Message-ID: <192249.c1254293495@nixpkgs.nixlore.dev>
In-Reply-To: <192249@nixpkgs.nixlore.dev>
References: <192249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192249#issuecomment-1254293495
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mostly gpl2Only with bits and pieces in MIT and BSD0.

```
AUTHORS
3:# SPDX-License-Identifier: GPL-2.0-only

README.md
4:SPDX-License-Identifier: GPL-2.0-only

NEWS
3:# SPDX-License-Identifier: GPL-2.0-only

constants.h
3:// SPDX-License-Identifier: GPL-2.0-only

file.c
5:// SPDX-License-Identifier: GPL-2.0-only

imageprocess.c
6:// SPDX-License-Identifier: GPL-2.0-only

doc/conf.py
3:# SPDX-License-Identifier: MIT

doc/basic-concepts.md
4:SPDX-License-Identifier: GPL-2.0-only

doc/file-formats.md
4:SPDX-License-Identifier: GPL-2.0-only

doc/image-processing.md
4:SPDX-License-Identifier: GPL-2.0-only

doc/unpaper.1.rst
3:.. SPDX-License-Identifier: GPL-2.0-only

imageprocess.h
5:// SPDX-License-Identifier: GPL-2.0-only

meson.build
3:# SPDX-License-Identifier: MIT

parse.c
5:// SPDX-License-Identifier: GPL-2.0-only

parse.h
5:// SPDX-License-Identifier: GPL-2.0-only

doc/img/multiple-input-files.png.license
3:SPDX-License-Identifier: GPL-2.0-only

doc/img/mask-scan.png.license
3:SPDX-License-Identifier: GPL-2.0-only

doc/img/mask-scan-detail1.png.license
3:SPDX-License-Identifier: GPL-2.0-only

doc/img/layout-templates.png.license
3:SPDX-License-Identifier: GPL-2.0-only

doc/img/blurfilter.png.license
3:SPDX-License-Identifier: GPL-2.0-only

doc/img/blackfilter-detail.png.license
3:SPDX-License-Identifier: GPL-2.0-only

doc/img/blackfilter.png.license
3:SPDX-License-Identifier: GPL-2.0-only

doc/img/blurfilter-detail.png.license
3:SPDX-License-Identifier: GPL-2.0-only

doc/img/border-align.png.license
3:SPDX-License-Identifier: GPL-2.0-only

doc/img/border-scan.png.license
3:SPDX-License-Identifier: GPL-2.0-only

doc/img/deskew-detail1.png.license
3:SPDX-License-Identifier: GPL-2.0-only

doc/img/deskew.png.license
3:SPDX-License-Identifier: GPL-2.0-only

doc/img/deskew-detail2.png.license
3:SPDX-License-Identifier: GPL-2.0-only

doc/img/documentation.odg.license
3:SPDX-License-Identifier: GPL-2.0-only

doc/img/input-pages.png.license
3:SPDX-License-Identifier: GPL-2.0-only

doc/img/mask-center.png.license
3:SPDX-License-Identifier: GPL-2.0-only

doc/img/mask-scan-detail2.png.license
3:SPDX-License-Identifier: GPL-2.0-only

doc/img/multiple-output-files.png.license
3:SPDX-License-Identifier: GPL-2.0-only

doc/img/noisefilter.png.license
3:SPDX-License-Identifier: GPL-2.0-only

doc/img/output-pages.png.license
3:SPDX-License-Identifier: GPL-2.0-only

doc/img/processing-order.png.license
3:SPDX-License-Identifier: GPL-2.0-only

doc/img/sheetspages.png.license
3:SPDX-License-Identifier: GPL-2.0-only

doc/img/standard-deviation.png.license
3:SPDX-License-Identifier: GPL-2.0-only

tools.c
5:// SPDX-License-Identifier: GPL-2.0-only

tools.h
5:// SPDX-License-Identifier: GPL-2.0-only

version.h.in
3: * SPDX-License-Identifier: 0BSD

unpaper.h
5:// SPDX-License-Identifier: GPL-2.0-only

unpaper.c
5:// SPDX-License-Identifier: GPL-2.0-only

tests/unpaper_tests.py
3:# SPDX-License-Identifier: GPL-2.0-only
4:# SPDX-License-Identifier: MIT

tests/source_images/imgsrc003.png.license
3:SPDX-License-Identifier: GPL-2.0-only

tests/golden_images/goldenE1-01.pbm.license
3:SPDX-License-Identifier: GPL-2.0-only

tests/golden_images/goldenC2.pbm.license
3:SPDX-License-Identifier: GPL-2.0-only

tests/golden_images/goldenB2.ppm.license
3:SPDX-License-Identifier: GPL-2.0-only

tests/golden_images/goldenB1.ppm.license
3:SPDX-License-Identifier: GPL-2.0-only

tests/golden_images/goldenA1.pbm.license
3:SPDX-License-Identifier: GPL-2.0-only

tests/golden_images/goldenB3.ppm.license
3:SPDX-License-Identifier: GPL-2.0-only

tests/golden_images/goldenC1.pbm.license
3:SPDX-License-Identifier: GPL-2.0-only

tests/golden_images/goldenC3.pbm.license
3:SPDX-License-Identifier: GPL-2.0-only

tests/golden_images/goldenD1.ppm.license
3:SPDX-License-Identifier: GPL-2.0-only

tests/golden_images/goldenD2.ppm.license
3:SPDX-License-Identifier: GPL-2.0-only

tests/golden_images/goldenD3.ppm.license
3:SPDX-License-Identifier: GPL-2.0-only

tests/golden_images/goldenE1-02.pbm.license
3:SPDX-License-Identifier: GPL-2.0-only

tests/source_images/imgsrc001.png.license
3:SPDX-License-Identifier: GPL-2.0-only

tests/source_images/imgsrc002.png.license
3:SPDX-License-Identifier: GPL-2.0-only

tests/golden_images/goldenE1-04.pbm.license
3:SPDX-License-Identifier: GPL-2.0-only

tests/golden_images/goldenE1-05.pbm.license
3:SPDX-License-Identifier: GPL-2.0-only

tests/source_images/imgsrc004.png.license
3:SPDX-License-Identifier: GPL-2.0-only

tests/golden_images/goldenE1-06.pbm.license
3:SPDX-License-Identifier: GPL-2.0-only

tests/source_images/imgsrc005.png.license
3:SPDX-License-Identifier: GPL-2.0-only

tests/golden_images/goldenF.pbm.license
3:SPDX-License-Identifier: GPL-2.0-only

tests/source_images/imgsrcE001.png.license
3:SPDX-License-Identifier: GPL-2.0-only

tests/source_images/imgsrcE002.png.license
3:SPDX-License-Identifier: GPL-2.0-only

tests/source_images/imgsrcE003.png.license
3:SPDX-License-Identifier: GPL-2.0-only

tests/golden_images/goldenE1-03.pbm.license
3:SPDX-License-Identifier: GPL-2.0-only
