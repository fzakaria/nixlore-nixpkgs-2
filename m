From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upwork: 5.5.0.11 -> 5.6.7.13
Date: Sat, 21 Aug 2021 10:17:33 +0000
Message-ID: <133631.rc693335997@nixpkgs.nixlore.dev>
In-Reply-To: <133631.patch.4c3354e17efd@nixpkgs.nixlore.dev>
References: <133631@nixpkgs.nixlore.dev> <133631.patch.4c3354e17efd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133631#discussion_r693335997
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/upwork/default.nix b/pkgs/applications/misc/upwork/default.nix
> @@ -1,16 +1,16 @@
>  { lib, stdenv, fetchurl, dpkg, wrapGAppsHook, autoPatchelfHook
>  , alsa-lib, atk, at-spi2-atk, at-spi2-core, cairo, cups, dbus, expat, fontconfig, freetype
> -, gdk-pixbuf, glib, gtk3, libnotify, libX11, libXcomposite, libXcursor, libXdamage, libuuid
> -, libXext, libXfixes, libXi, libXrandr, libXrender, libXtst, nspr, nss, libxcb
> -, pango, systemd, libXScrnSaver, libcxx, libpulseaudio }:
> +, gdk-pixbuf, glib, gtk3, libcxx, libdrm, libnotify, libpulseaudio, libuuid, libX11, libxcb
> +, libXcomposite, libXcursor, libXdamage, libXext, libXfixes, libXi, libXrandr, libXrender
> +, libXScrnSaver, libXtst, mesa, nspr, nss, pango, systemd }:

Reflowing this makes the diff way bigger than it needs to be.
