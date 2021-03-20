From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: 1.30.0 -> 1.30.2
Date: Sat, 20 Mar 2021 16:09:44 +0000
Message-ID: <117030.c803395381@nixpkgs.nixlore.dev>
In-Reply-To: <117030@nixpkgs.nixlore.dev>
References: <117030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117030#issuecomment-803395381
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117030` at 4b3c6605 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  127 packages marked as broken and skipped:

- gimpPlugins.exposureBlend
- gimpPlugins.texturize
- glimpsePlugins.exposureBlend
- glimpsePlugins.texturize
- gnome3.gnome-books
- gnome3.gnome-documents
- gnunet-gtk
- libsForQt512.akonadi-calendar
- libsForQt512.akonadiconsole
- libsForQt512.alkimia
- ...

  527 packages skipped due to time constraints:

- adapta-gtk-theme
- almanah
- apostrophe
- appgate-sdp
- arc-theme
- areca
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- astroid
- ...

  2 packages built successfully:

- networkmanager <https://gist.github.com/a1d956c26737af150ba821447010d19d>
- networkmanager_dmenu <https://gist.github.com/c26cb26a0b4bedcfd8d74c734d0c849f>

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/networking/networkmanager/default.nix:1:63:
```
  |
1 | { lib, stdenv, fetchurl, substituteAll, intltool, pkg-config, fetchpatch, dbus
  |                                                               ^
```
