From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polar: init at 1.3.0
Date: Thu, 21 Apr 2022 00:27:21 +0000
Message-ID: <146421.rc854670196@nixpkgs.nixlore.dev>
In-Reply-To: <146421.patch.7bdc7dcdfcb0@nixpkgs.nixlore.dev>
References: <146421@nixpkgs.nixlore.dev> <146421.patch.7bdc7dcdfcb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146421#discussion_r854670196
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/polar/default.nix b/pkgs/applications/blockchains/polar/default.nix
> @@ -0,0 +1,84 @@
> +{ fetchurl, lib, stdenv, autoPatchelfHook, dpkg, curl, libX11, libXext, squashfsTools
> +, xorg, makeWrapper, wrapGAppsHook, freetype, glib, pango
> +, atk, gdk-pixbuf, gtk3, cups, nss, libpng, libnotify, libgcrypt
> +, systemd, fontconfig, ffmpeg, dbus, at-spi2-atk
> +, at-spi2-core, mesa, libxkbcommon, makeDesktopItem }:
> +
> +let
> +  desktopItem = makeDesktopItem {

That is unused. I think you want to use copyDesktopItems.
