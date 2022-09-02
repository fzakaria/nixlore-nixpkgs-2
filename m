From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geeqie: missing webp support
Date: Fri, 02 Sep 2022 16:28:20 +0000
Message-ID: <182594.c1235696279@nixpkgs.nixlore.dev>
In-Reply-To: <182594@nixpkgs.nixlore.dev>
References: <182594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182594#issuecomment-1235696279
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just add `libwebp` to `buildInputs`

we may want to add other libs while we're at it

config summary with webp:

```
Localization:
  NLS support:   yes
  LINGUAS:        ar be bg ca cs da de el en_GB eo es et eu fi fr hu id it ja ko nb nl pl pt_BR ro ru sk sl sr@latin sr sv th tlh tr uk vi zh_CN zh_TW

Settings:
  Developer:     no
  Debug flags:   no
  Debug log:     yes
  Deprecated:    no

Support:
  LCMS:          yes
  Exiv2:         yes
  Lirc:          no
  Clutter:       yes
  Libchamplain:         yes
  Libchamplain-gtk:     yes
  Lua:           no
  FFmpegthumbnailer:    yes
  Pdf:           no
  HEIF:          no
  WebP:          yes
  DjVu:          no
  J2K:           no
  LibRaw:        no
  Libjxl:        no
  Libarchive:    no

Documentation:
  Doxygen:       /nix/store/dyx1qgccr98zkwgskg1q42syx90nqc7d-doxygen-1.9.4/bin/doxygen
  doc-tool:      
```
