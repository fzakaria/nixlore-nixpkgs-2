From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: add build option for JPEG XL image format
Date: Thu, 23 Sep 2021 16:57:03 +0000
Message-ID: <139160.c925990638@nixpkgs.nixlore.dev>
In-Reply-To: <139160@nixpkgs.nixlore.dev>
References: <139160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139160#issuecomment-925990638
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139160` at 8c14c521 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- autotrace
- dvd-slideshow
- invoice2data
- scribus

  2 packages failed to build:

- synfigstudio <https://gist.github.com/6323ddf70b2ea2ae3853487ee58a8f96>
- vimiv <https://gist.github.com/bc8585b4b71ea1ef3dfe2b7b192b9370>

  166 packages skipped due to time constraints:

- abiword
- adapta-gtk-theme
- almanah
- arc-theme
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- asymptote
- authenticator
- awesome (awesome-4-0)
- ...

  102 packages built successfully:

- aether
- asc-key-to-qr-code-gif
- ballerburg
- betterlockscreen
- bisq-desktop
- blockhash
- brasero-original
- cataract
- cataract-unstable
- cd-hit
- crypto-org-wallet
- cuneiform
- deliantra-arch
- deliantra-maps
- deliantra-server
- devede
- dmtx-utils
- docbook2odf
- dvdauthor
- dvdbackup
- fbida
- fgallery
- fontpreview
- freedroid
- frescobaldi
- gnome.gdm
- goattracker
- goattracker-stereo
- gopro
- hello-wayland
- i3lock-fancy
- i3lock-pixeled
- imagemagick
- imagemagick6
- imagemagick6Big
- imagemagick6_light
- imagemagickBig
- imagemagick_light
- joplin
- ledger-live-desktop
- libpst
- libvisio2svg
- libwmf
- lilypond
- lsix
- mastodon
- mate.caja-extensions
- mate.caja-with-extensions
- megapixels
- multilockscreen
- netbeans
- nixos-icons
- noteshrink
- numworks-epsilon
- optar
- otpclient
- pdf-redact-tools
- pdf2odt
- pdfsandwich
- perl532Packages.BarcodeZBar
- perl532Packages.Gtk3ImageView
- perl532Packages.PerlMagick (perl532Packages.ImageMagick)
- perl534Packages.BarcodeZBar
- perl534Packages.Gtk3ImageView
- perl534Packages.PerlMagick (perl534Packages.ImageMagick)
- php74Extensions.imagick
- php80Extensions.imagick
- portmod
- pqiv
- protonvpn-gui
- python38Packages.Wand
- python38Packages.pyvips
- python38Packages.pywal
- python39Packages.Wand
- python39Packages.pyocr
- python39Packages.pyvips
- pywal (python39Packages.pywal)
- recoverjpeg
- ripcord
- rubyPackages.rmagick (rubyPackages_2_7.rmagick)
- rubyPackages.ruby-vips (rubyPackages_2_7.ruby-vips)
- rubyPackages_2_6.rmagick
- rubyPackages_2_6.ruby-vips
- rubyPackages_3_0.rmagick
- rubyPackages_3_0.ruby-vips
- shutter
- solfege
- soulseekqt
- split2flac
- stm32cubemx
- swaylock-fancy
- t-rec
- timelapse-deflicker
- tiv
- ttygif
- urn-timer
- vcs
- vips
- wpgtk
- wv
- xscast
- zbar

  10 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/7af3psmdq8vpcvrn2ph1wjxwcqn19njk-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/g6p00x0jklkpiapiqr6c92x2706fjaim-imagemagick-6.9.12-19-dev/bin/MagickCore-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:85:0:
```
   |
85 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/7af3psmdq8vpcvrn2ph1wjxwcqn19njk-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/g6p00x0jklkpiapiqr6c92x2706fjaim-imagemagick-6.9.12-19-dev/bin/Wand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:85:0:
```
   |
85 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/7af3psmdq8vpcvrn2ph1wjxwcqn19njk-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/g6p00x0jklkpiapiqr6c92x2706fjaim-imagemagick-6.9.12-19-dev/bin/MagickWand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:85:0:
```
   |
85 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/7af3psmdq8vpcvrn2ph1wjxwcqn19njk-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/g6p00x0jklkpiapiqr6c92x2706fjaim-imagemagick-6.9.12-19-dev/bin/MagickCore-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:85:0:
```
   |
85 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/7af3psmdq8vpcvrn2ph1wjxwcqn19njk-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/g6p00x0jklkpiapiqr6c92x2706fjaim-imagemagick-6.9.12-19-dev/bin/Magick++-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:85:0:
```
   |
85 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/7af3psmdq8vpcvrn2ph1wjxwcqn19njk-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/g6p00x0jklkpiapiqr6c92x2706fjaim-imagemagick-6.9.12-19-dev/bin/MagickWand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:85:0:
```
   |
85 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/7af3psmdq8vpcvrn2ph1wjxwcqn19njk-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/g6p00x0jklkpiapiqr6c92x2706fjaim-imagemagick-6.9.12-19-dev/bin/Magick-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:85:0:
```
   |
85 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/7af3psmdq8vpcvrn2ph1wjxwcqn19njk-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/g6p00x0jklkpiapiqr6c92x2706fjaim-imagemagick-6.9.12-19-dev/bin/Magick-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:85:0:
```
   |
85 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/7af3psmdq8vpcvrn2ph1wjxwcqn19njk-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/g6p00x0jklkpiapiqr6c92x2706fjaim-imagemagick-6.9.12-19-dev/bin/Magick++-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:85:0:
```
   |
85 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/7af3psmdq8vpcvrn2ph1wjxwcqn19njk-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/g6p00x0jklkpiapiqr6c92x2706fjaim-imagemagick-6.9.12-19-dev/bin/Wand-config'
Near pkgs/applications/graphics/ImageMagick/6.x.nix:85:0:
```
   |
85 |     description = "A software suite to create, edit, compose, or convert bitmap images";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
