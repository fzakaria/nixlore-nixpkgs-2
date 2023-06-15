From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: drop util-linux on darwin
Date: Thu, 15 Jun 2023 10:48:57 +0000
Message-ID: <237883.c1592809522@nixpkgs.nixlore.dev>
In-Reply-To: <237883@nixpkgs.nixlore.dev>
References: <237883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237883#issuecomment-1592809522
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 237883` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- haskellPackages.gtk-mac-integration
- haskellPackages.gtk-mac-integration.data
- haskellPackages.gtk-mac-integration.doc
- haskellPackages.gtk-traymanager
- haskellPackages.gtk-traymanager.doc
- haskellPackages.gtk3-mac-integration
- haskellPackages.gtk3-mac-integration.data
- haskellPackages.gtk3-mac-integration.doc

  55 packages built:

- haskellPackages.Chart-gtk
- haskellPackages.Chart-gtk.doc
- haskellPackages.Chart-gtk3
- haskellPackages.Chart-gtk3.doc
- haskellPackages.Chart-tests
- haskellPackages.Chart-tests.doc
- haskellPackages.cairo-appbase
- haskellPackages.cairo-appbase.data
- haskellPackages.cairo-appbase.doc
- haskellPackages.diagrams-gtk
- haskellPackages.diagrams-gtk.doc
- haskellPackages.ghc-vis
- haskellPackages.ghc-vis.data
- haskellPackages.ghc-vis.doc
- haskellPackages.gio
- haskellPackages.gio.data
- haskellPackages.gio.doc
- haskellPackages.gtk
- haskellPackages.gtk-jsinput
- haskellPackages.gtk-jsinput.doc
- haskellPackages.gtk-largeTreeStore
- haskellPackages.gtk-largeTreeStore.doc
- haskellPackages.gtk-simple-list-view
- haskellPackages.gtk-simple-list-view.doc
- haskellPackages.gtk-toggle-button-list
- haskellPackages.gtk-toggle-button-list.doc
- haskellPackages.gtk.data
- haskellPackages.gtk.doc
- haskellPackages.gtk3
- haskellPackages.gtk3.data
- haskellPackages.gtk3.doc
- haskellPackages.hXmixer
- haskellPackages.hXmixer.doc
- haskellPackages.indian-language-font-converter
- haskellPackages.indian-language-font-converter.doc
- haskellPackages.isiz
- haskellPackages.isiz.doc
- haskellPackages.libnotify
- haskellPackages.libnotify.doc
- haskellPackages.nc-indicators
- haskellPackages.nc-indicators.doc
- haskellPackages.osdkeys
- haskellPackages.osdkeys.doc
- haskellPackages.qr
- haskellPackages.qr.doc
- haskellPackages.recursive-line-count
- haskellPackages.recursive-line-count.doc
- haskellPackages.threadscope
- haskellPackages.threadscope.bin
- haskellPackages.threadscope.data
- haskellPackages.threadscope.doc
- haskellPackages.typed-spreadsheet
- haskellPackages.typed-spreadsheet.doc
- haskellPackages.xdot
- haskellPackages.xdot.doc
