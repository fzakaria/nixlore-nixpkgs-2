From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libical: 3.0.9 -> 3.0.10
Date: Tue, 27 Apr 2021 06:47:42 +0000
Message-ID: <120826.c827357781@nixpkgs.nixlore.dev>
In-Reply-To: <120826@nixpkgs.nixlore.dev>
References: <120826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120826#issuecomment-827357781
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120826` at dd6c14a8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  185 packages marked as broken and skipped:

- gimpPlugins.exposureBlend
- gimpPlugins.texturize
- glimpsePlugins.exposureBlend
- glimpsePlugins.texturize
- gnokii
- gnome3.gnome-books
- gnome3.gnome-documents
- gnunet-gtk
- libsForQt512.akonadi-calendar
- libsForQt512.akonadi-import-wizard
- ...

  772 packages skipped due to time constraints:

- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- almanah
- anydesk
- apostrophe
- appgate-sdp
- aravis
- arc-theme
- areca
- arx-libertatis
- ...

  16 packages built successfully:

- bluez (bluez5)
- cwiid
- libical
- libnma
- linuxPackages.xpadneo (linuxPackages_5_10.xpadneo)
- networkmanager
- obex_data_server
- obexfs
- obexftp
- openobex
- python38Packages.bleak
- python38Packages.pybluez
- python38Packages.python-dbusmock
- ubertooth
- urserver
- wiiuse

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libical/default.nix:92:3:
```
   |
92 |   meta = with lib; {
   |   ^
```
