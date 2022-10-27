From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar(MediaPlayer): use python 3.10
Date: Thu, 27 Oct 2022 16:14:12 +0000
Message-ID: <198072.rc1007104719@nixpkgs.nixlore.dev>
In-Reply-To: <198072.patch.6852d058af8e@nixpkgs.nixlore.dev>
References: <198072@nixpkgs.nixlore.dev> <198072.patch.6852d058af8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198072#discussion_r1007104719
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/waybar/default.nix b/pkgs/applications/misc/waybar/default.nix
> @@ -29,7 +29,7 @@
>  , traySupport     ? true,  libdbusmenu-gtk3
>  , udevSupport     ? true,  udev
>  , upowerSupport   ? true,  upower
> -, withMediaPlayer ? false, glib, gobject-introspection, python3, python38Packages, playerctl
> +, withMediaPlayer ? false, glib, gobject-introspection, python3, python310Packages, playerctl

Why not use `python3Packages` instead? Specially because you're using `python3` already, so this can get messy.
