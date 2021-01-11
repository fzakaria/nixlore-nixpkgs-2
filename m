From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exodus: 20.12.4 -> 21.1.7
Date: Mon, 11 Jan 2021 17:20:20 +0000
Message-ID: <109018.rc555212360@nixpkgs.nixlore.dev>
In-Reply-To: <109018.rc555077459@nixpkgs.nixlore.dev>
References: <109018@nixpkgs.nixlore.dev> <109018.rc555077459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109018#discussion_r555212360
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/exodus/default.nix b/pkgs/applications/blockchains/exodus/default.nix
> @@ -1,14 +1,14 @@
>  { stdenv, lib, fetchurl, unzip, glib, systemd, nss, nspr, gtk3-x11, pango,
>  atk, cairo, gdk-pixbuf, xorg, xorg_sys_opengl, util-linux, alsaLib, dbus, at-spi2-atk,
> -cups, vivaldi-ffmpeg-codecs, libpulseaudio, at-spi2-core }:
> +cups, vivaldi-ffmpeg-codecs, libpulseaudio, at-spi2-core, libxkbcommon, mesa_noglu }:

It is not evaling. It makes no difference if I use nixos or not.
