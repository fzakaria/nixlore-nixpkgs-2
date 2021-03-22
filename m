From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: remove breaking quotes in configure
Date: Mon, 22 Mar 2021 02:39:10 +0000
Message-ID: <117158.c803722791@nixpkgs.nixlore.dev>
In-Reply-To: <117158@nixpkgs.nixlore.dev>
References: <117158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117158#issuecomment-803722791
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117158` at 175b6f92 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages marked as broken and skipped:

- autotrace
- gimpPlugins.exposureBlend
- gimpPlugins.texturize
- glimpsePlugins.exposureBlend
- glimpsePlugins.texturize
- gnome3.gnome-documents
- hhvm
- invoice2data
- spring
- springLobby
- ...

  120 packages skipped due to time constraints:

- abiword
- adapta-gtk-theme
- arc-theme
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- asymptote
- awesome (awesome-4-0)
- beets
- bibata-cursors
- ...

  107 packages built successfully:

- asc-key-to-qr-code-gif
- beetsExternalPlugins.alternatives
- beetsExternalPlugins.copyartifacts
- beetsExternalPlugins.extrafiles
- betterlockscreen
- blockhash
- brasero
- brasero-original
- cd-hit
- chafa
- cuneiform
- devede
- dmtx-utils
- docbook2odf
- dvd-slideshow
- dvdauthor
- dvdbackup
- fbida
- fgallery
- fontpreview
- fped
- freedroid
- frescobaldi
- gnome3.gdm
- gnome3.gnome-panel
- goattracker
- goattracker-stereo
- gopro
- hello-wayland
- i3lock-fancy
- i3lock-pixeled
- imagemagick
- imagemagickBig
- imagemagick_light
- imgproxy
- ldgallery
- ledger-live-desktop
- libwmf
- lilypond
- mastodon
- mate.caja-extensions
- mate.caja-with-extensions
- mediainfo-gui
- megapixels
- multilockscreen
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
- playonlinux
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
- sound-juicer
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
- zbar

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/graphics/ImageMagick/7.0.nix:87:3:
```
   |
87 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 117158` at 175b6f92 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages marked as broken and skipped:

- asymptote
- autotrace
- devede
- gnome3.gnome-documents
- gopro
- invoice2data
- photoflow
- split2flac
- spring
- springLobby
- ...

  86 packages skipped due to time constraints:

- abiword
- adapta-gtk-theme
- arc-theme
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- awesome (awesome-4-0)
- beets
- bibata-cursors
- bibata-cursors-translucent
- ...

  87 packages built successfully:

- asc-key-to-qr-code-gif
- beetsExternalPlugins.alternatives
- beetsExternalPlugins.copyartifacts
- beetsExternalPlugins.extrafiles
- betterlockscreen
- blockhash
- brasero
- brasero-original
- calibre
- cd-hit
- chafa
- cuneiform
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
- gnome3.gnome-initial-setup
- gnome3.gnome-panel
- goattracker
- goattracker-stereo
- hello-wayland
- i3lock-fancy
- i3lock-pixeled
- imagemagick
- imagemagickBig
- imagemagick_light
- imgproxy
- ldgallery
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
- shutter
- solfege
- sound-juicer
- stm32cubemx
- swaylock-fancy
- tango-icon-theme
- timelapse-deflicker
- ttygif
- variety
- vips
- wpgtk
- wv
- xfce.xfce4icontheme (xfce.xfce4-icon-theme)
- zbar

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/graphics/ImageMagick/7.0.nix:87:3:
```
   |
87 |   meta = with lib; {
   |   ^
```
