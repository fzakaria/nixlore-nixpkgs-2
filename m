From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwayland: 1.20.10 -> 21.1.1
Date: Tue, 09 Mar 2021 15:43:23 +0000
Message-ID: <115552.rc590484202@nixpkgs.nixlore.dev>
In-Reply-To: <115552.patch.c7ddfc0760ee@nixpkgs.nixlore.dev>
References: <115552@nixpkgs.nixlore.dev> <115552.patch.c7ddfc0760ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115552#discussion_r590484202
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/xwayland.nix b/pkgs/servers/x11/xorg/xwayland.nix
> @@ -1,30 +1,27 @@
>  { lib, wayland, wayland-protocols, xorgserver, xkbcomp, xkeyboard_config
> -, epoxy, libxslt, libunwind, makeWrapper, egl-wayland
> -, defaultFontPath ? "" }:
> +, epoxy, libtirpc, libxslt, libunwind, makeWrapper, egl-wayland, fetchurl, meson, ninja
> +, pkg-config, fontutil, defaultFontPath ? "" }:
>  
>  with lib;

While we are reworking this expression this can be removed.
