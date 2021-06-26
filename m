From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-20.09] imagemagick6: 6.9.12-16 -> 6.9.12-17
Date: Sat, 26 Jun 2021 15:40:02 +0000
Message-ID: <128210.c869019967@nixpkgs.nixlore.dev>
In-Reply-To: <128210@nixpkgs.nixlore.dev>
References: <128210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128210#issuecomment-869019967
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128210` at 76b1c725 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- asymptote
- autotrace
- betterlockscreen
- devede
- gopro
- i3lock-fancy
- invoice2data
- k9copy
- split2flac

  5 packages failed to build:

- imgproxy <https://gist.github.com/47a70ad9bc202e2aa3ca7799135a20ed>
- openspades <https://gist.github.com/69cb44145ecb4eed5df27582a67b5597>
- python38Packages.pythonmagick <https://gist.github.com/61cc64de81c0423c5e1b34e8895c592c>
- synfigstudio <https://gist.github.com/728eec7baac6e757ae18f80bc9639fe1>
- vimiv <https://gist.github.com/b6e4a8b663cc6bc1ccf4979570106381>

  86 packages skipped due to time constraints:

- abiword
- adapta-gtk-theme
- arc-theme
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- baresip
- bibata-cursors
- bibata-cursors-translucent
- bibata-extra-cursors
- ...

  70 packages built successfully:

- asc-key-to-qr-code-gif
- awesome (awesome-4-0)
- beets
- blockhash
- brasero-original
- calibre (calibre-py3)
- calibre-py2
- cataract
- cataract-unstable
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
- goattracker
- goattracker-stereo
- i3lock-pixeled
- imagemagick
- imagemagickBig
- imagemagick_light
- kitty
- libpst
- libwmf
- mail-notification
- mate.caja-extensions
- mediainfo-gui
- netbeans
- noteshrink
- optar
- pdf-redact-tools
- pdf2odt
- pdfsandwich
- perl530Packages.PerlMagick
- perl532Packages.PerlMagick
- pfstools
- phash
- pqiv
- protonvpn-gui
- pstoedit
- python27Packages.SQLAlchemy-ImageAttach
- python37Packages.SQLAlchemy-ImageAttach
- python37Packages.pywal
- python38Packages.SQLAlchemy-ImageAttach
- pywal (python38Packages.pywal)
- recoverjpeg
- rss-glx
- shutter
- stm32cubemx
- swaylock-fancy
- tango-icon-theme
- timelapse-deflicker
- tuxpaint
- variety
- vips
- windowmaker
- wpgtk
- wv
- xastir
- xfce.xfce4icontheme (xfce.xfce4-icon-theme)
- xfce.xfce4-windowck-plugin (xfce.xfce4_windowck_plugin)
- yubikey-personalization-gui
- zbar

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 128210` at 76b1c725 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- autotrace
- invoice2data
- k9copy

  1 package failed to build:

- python38Packages.pythonmagick <https://gist.github.com/a85c119ef13a794b9ddddd0380503aa5>

  172 packages skipped due to time constraints:

- abiword
- adapta-gtk-theme
- arc-theme
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- asymptote
- awesome (awesome-4-0)
- baresip
- beets
- ...

  34 packages built successfully:

- asc-key-to-qr-code-gif
- betterlockscreen
- blockhash
- brasero-original
- devede
- docbook2odf
- dvd-slideshow
- dvdauthor
- fbida
- fgallery
- fontpreview
- gopro
- i3lock-fancy
- i3lock-pixeled
- imagemagick
- imagemagickBig
- imagemagick_light
- ledger-live-desktop
- libwmf
- nixos-icons
- noteshrink
- optar
- pdf-redact-tools
- pdf2odt
- pdfsandwich
- perl532Packages.PerlMagick
- python37Packages.pywal
- pywal (python38Packages.pywal)
- recoverjpeg
- shutter
- swaylock-fancy
- timelapse-deflicker
- wpgtk
- xscast

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
