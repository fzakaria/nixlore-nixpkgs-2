From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwayland: 1.20.10 -> 21.1.1
Date: Wed, 31 Mar 2021 17:33:47 +0000
Message-ID: <115552.rc605091454@nixpkgs.nixlore.dev>
In-Reply-To: <115552.patch.c7ddfc0760ee@nixpkgs.nixlore.dev>
References: <115552@nixpkgs.nixlore.dev> <115552.patch.c7ddfc0760ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115552#discussion_r605091454
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/xwayland.nix b/pkgs/servers/x11/xorg/xwayland.nix
> @@ -1,37 +1,31 @@
> [...]
> +, epoxy, libtirpc, libxslt, libunwind, makeWrapper, egl-wayland, fetchurl, meson, ninja
> +, pkg-config, fontutil, defaultFontPath ? "" }:
>  
>  xorgserver.overrideAttrs (oldAttrs: {
>  
> -  name = "xwayland-${xorgserver.version}";
> -  buildInputs = oldAttrs.buildInputs ++ [ egl-wayland ];
> +  name = "xwayland-21.1.0";

New packages should contain pname + version.
