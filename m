From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwayland: 1.20.10 -> 21.1.1
Date: Wed, 10 Mar 2021 06:44:46 +0000
Message-ID: <115552.rc591116323@nixpkgs.nixlore.dev>
In-Reply-To: <115552.rc590484202@nixpkgs.nixlore.dev>
References: <115552@nixpkgs.nixlore.dev> <115552.rc590484202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115552#discussion_r591116323
X-GitHub-Login: Emantor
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

I'd move this to `meta = with lib; {`.
