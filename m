From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djvulibre: 3.5.27 -> 3.5.28
Date: Thu, 29 Apr 2021 15:55:13 +0000
Message-ID: <121168.c829359187@nixpkgs.nixlore.dev>
In-Reply-To: <121168@nixpkgs.nixlore.dev>
References: <121168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121168#issuecomment-829359187
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121168` at a2a77581 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  18 packages marked as broken and skipped:

- asymptote
- autotrace
- devede
- gnome3.gnome-books
- gnome3.gnome-documents
- gopro
- invoice2data
- k2pdfopt
- libsForQt512.okular
- photoflow
- ...

  2 packages failed to build:

- haskellPackages.gi-vips <https://gist.github.com/0f5121bbd24dfa9c0121f4282a61b38a>
- natron <https://gist.github.com/d893cb3291c35a5ffe13e64a94be879f>

  111 packages skipped due to time constraints:

- abiword
- adapta-gtk-theme
- almanah
- arc-theme
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- awesome (awesome-4-0)
- beets
- bibata-cursors
- ...

  87 packages built successfully:

- asc-key-to-qr-code-gif
- beetsExternalPlugins.alternatives
- beetsExternalPlugins.copyartifacts
- beetsExternalPlugins.extrafiles
- betterlockscreen
- blockhash
- cataract
- cataract-unstable
- cd-hit
- chafa
- cuneiform
- djvu2pdf
- djvulibre
- dmtx-utils
- docbook2odf
- dvd-slideshow
- dvdauthor
- dvdbackup
- fbida
- fgallery
- fontpreview
- foxtrotgps
- fped
- freedroid
- frescobaldi
- gnome3.gdm
- goattracker
- goattracker-stereo
- hello-wayland
- i3lock-fancy
- i3lock-pixeled
- imagemagick
- imagemagick6
- imagemagickBig
- imgproxy
- ldgallery
- libpst
- libwmf
- lilypond
- mate.caja-extensions
- mediainfo-gui
- megapixels
- multilockscreen
- netbeans
- noteshrink
- optar
- paperwork
- pdf-redact-tools
- pdf2odt
- pdfsandwich
- perl530Packages.Gtk3ImageView
- perl530Packages.PerlMagick
- perl532Packages.Gtk3ImageView
- perl532Packages.PerlMagick
- portmod
- pqiv
- protonvpn-gui
- python38Packages.SQLAlchemy-ImageAttach
- python38Packages.Wand
- python38Packages.paperwork-backend
- python38Packages.paperwork-shell
- python38Packages.pyocr
- python38Packages.pyvips
- pywal (python38Packages.pywal)
- python39Packages.SQLAlchemy-ImageAttach
- python39Packages.Wand
- python39Packages.paperwork-backend
- python39Packages.paperwork-shell
- python39Packages.pyocr
- python39Packages.pyvips
- python39Packages.pywal
- recoverjpeg
- shutter
- solfege
- stm32cubemx
- swaylock-fancy
- tango-icon-theme
- timelapse-deflicker
- ttygif
- tuxpaint
- variety
- vips
- wpgtk
- wv
- xfce.xfce4icontheme (xfce.xfce4-icon-theme)
- zathura
- zbar

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121168` at a2a77581 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  18 packages marked as broken and skipped:

- autotrace
- gimpPlugins.exposureBlend
- gimpPlugins.texturize
- glimpsePlugins.exposureBlend
- glimpsePlugins.texturize
- gnome3.gnome-books
- gnome3.gnome-documents
- hhvm
- invoice2data
- k2pdfopt
- ...

  2 packages failed to build:

- haskellPackages.gi-vips <https://gist.github.com/7479725b370d7edd23c61c90f5783940>
- pdf2djvu <https://gist.github.com/9aab3e30f13a6bf59f89b0f6efc01a40>

  146 packages skipped due to time constraints:

- abiword
- adapta-gtk-theme
- almanah
- arc-theme
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- asymptote
- awesome (awesome-4-0)
- beets
- ...

  110 packages built successfully:

- asc-key-to-qr-code-gif
- beetsExternalPlugins.alternatives
- beetsExternalPlugins.copyartifacts
- beetsExternalPlugins.extrafiles
- betterlockscreen
- blockhash
- cd-hit
- chafa
- crypto-org-wallet
- cuneiform
- devede
- djvu2pdf
- djvulibre
- dmtx-utils
- docbook2odf
- dvd-slideshow
- dvdauthor
- dvdbackup
- fbida
- fgallery
- fontpreview
- foxtrotgps
- fped
- freedroid
- frescobaldi
- gnome3.gdm
- goattracker
- goattracker-stereo
- gopro
- hello-wayland
- i3lock-fancy
- i3lock-pixeled
- imagemagick
- imagemagickBig
- imgproxy
- ldgallery
- ledger-live-desktop
- libpst
- libwmf
- lilypond
- mastodon
- mate.caja-extensions
- mate.caja-with-extensions
- mediainfo-gui
- megapixels
- multilockscreen
- natron
- netbeans
- nixos-icons
- noteshrink
- optar
- paperless
- paperwork
- pdf-redact-tools
- pdf2odt
- pdfsandwich
- perl530Packages.Gtk3ImageView
- perl530Packages.PerlMagick
- perl532Packages.Gtk3ImageView
- perl532Packages.PerlMagick
- php73Extensions.imagick
- php74Extensions.imagick
- php80Extensions.imagick
- portmod
- pqiv
- protonvpn-gui
- pstoedit
- python38Packages.SQLAlchemy-ImageAttach
- python38Packages.Wand
- python38Packages.paperwork-backend
- python38Packages.paperwork-shell
- python38Packages.pyocr
- python38Packages.pyvips
- pywal (python38Packages.pywal)
- python39Packages.SQLAlchemy-ImageAttach
- python39Packages.Wand
- python39Packages.paperwork-backend
- python39Packages.paperwork-shell
- python39Packages.pyocr
- python39Packages.pyvips
- python39Packages.pywal
- recoverjpeg
- ripcord
- rubyPackages.rmagick (rubyPackages_2_6.rmagick)
- rubyPackages.ruby-vips (rubyPackages_2_6.ruby-vips)
- rubyPackages_2_7.rmagick
- rubyPackages_2_7.ruby-vips
- rubyPackages_3_0.rmagick
- rubyPackages_3_0.ruby-vips
- shutter
- solfege
- soulseekqt
- split2flac
- stm32cubemx
- swaylock-fancy
- tango-icon-theme
- timelapse-deflicker
- tiv
- ttygif
- urn-timer
- vapoursynth
- variety
- vcs
- vips
- wpgtk
- wv
- xfce.xfce4icontheme (xfce.xfce4-icon-theme)
- xscast
- zathura
- zbar

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/djvulibre/default.nix:30:5:
```
   |
30 |     license = licenses.gpl2;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
