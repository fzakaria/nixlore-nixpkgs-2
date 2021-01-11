From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exodus: 20.12.4 -> 21.1.7
Date: Mon, 11 Jan 2021 15:27:29 +0000
Message-ID: <109018.rc555126098@nixpkgs.nixlore.dev>
In-Reply-To: <109018.rc555077459@nixpkgs.nixlore.dev>
References: <109018@nixpkgs.nixlore.dev> <109018.rc555077459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109018#discussion_r555126098
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/exodus/default.nix b/pkgs/applications/blockchains/exodus/default.nix
> @@ -1,14 +1,14 @@
>  { stdenv, lib, fetchurl, unzip, glib, systemd, nss, nspr, gtk3-x11, pango,
>  atk, cairo, gdk-pixbuf, xorg, xorg_sys_opengl, util-linux, alsaLib, dbus, at-spi2-atk,
> -cups, vivaldi-ffmpeg-codecs, libpulseaudio, at-spi2-core }:
> +cups, vivaldi-ffmpeg-codecs, libpulseaudio, at-spi2-core, libxkbcommon, mesa_noglu }:

![image](https://user-images.githubusercontent.com/9866621/104200517-ad69a280-5420-11eb-962c-af88ba595c58.png)

https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+sort%3Aupdated-desc+mesa_noglu+is%3Aclosed

https://github.com/NixOS/nixpkgs/pull/40438/files#diff-119b59a5c3a9310171e85e5ff6c05b1135904b4accc30d92cf3b9b98dedd3f41R495

:shrug: I don't usually package graphical programs for nix so some guidance would be appreciated.
Is it not building for you? Are you using your nixos machine?
