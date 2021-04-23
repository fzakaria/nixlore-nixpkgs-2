From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.0.11-6 -> 7.0.11-8
Date: Fri, 23 Apr 2021 22:30:39 +0000
Message-ID: <120456.c825971912@nixpkgs.nixlore.dev>
In-Reply-To: <120456@nixpkgs.nixlore.dev>
References: <120456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120456#issuecomment-825971912
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120456` at 4a965004 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages marked as broken and skipped:

- autotrace
- gimpPlugins.exposureBlend
- gimpPlugins.texturize
- glimpsePlugins.exposureBlend
- glimpsePlugins.texturize
- gnome3.gnome-documents
- hhvm
- invoice2data
- scribus
- spring
- ...

  1 package failed to build:

- haskellPackages.gi-vips <https://gist.github.com/71343d1b8d270d62f93423fbc50825af>

  126 packages skipped due to time constraints:

- abiword
- adapta-gtk-theme
- arc-theme
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- asymptote
- awesome (awesome-4-0)
- beets
- beetsExternalPlugins.alternatives
- ...

  109 packages built successfully:

- almanah
- asc-key-to-qr-code-gif
- betterlockscreen
- blockhash
- brasero
- brasero-original
- cd-hit
- chafa
- crypto-org-wallet
- cuneiform
- devede
- dmtx-utils
- docbook2odf
- dvd-slideshow
- dvdauthor
- dvdbackup
- evolution
- evolution-ews
- evolutionWithPlugins
- fbida
- fgallery
- fontpreview
- foxtrotgps
- fped
- freedroid
- frescobaldi
- gnome3.gdm
- gnome3.gnome-initial-setup
- goattracker
- goattracker-stereo
- gopro
- hello-wayland
- i3lock-fancy
- i3lock-pixeled
- imagemagick
- imagemagickBig
- imagemagick_light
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
- playonlinux
- portmod
- pqiv
- protonvpn-gui
- python38Packages.Wand
- python38Packages.paperwork-backend
- python38Packages.paperwork-shell
- python38Packages.pyocr
- python38Packages.pyvips
- pywal (python38Packages.pywal)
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
- zbar

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120456` at 4a965004 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages marked as broken and skipped:

- asymptote
- autotrace
- devede
- gnome3.gnome-documents
- gopro
- invoice2data
- photoflow
- scribus
- split2flac
- spring
- ...

  1 package failed to build:

- natron <https://gist.github.com/5b99c16d53e9dd6099aa97f0f1c24dfe>

  93 packages skipped due to time constraints:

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

  86 packages built successfully:

- almanah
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
- dmtx-utils
- docbook2odf
- dvd-slideshow
- dvdauthor
- dvdbackup
- evolution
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
- libpst
- libwmf
- lilypond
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

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
