From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphviz: 2.42.2 -> 2.47.2
Date: Mon, 17 May 2021 17:27:24 +0000
Message-ID: <123108.rc633721073@nixpkgs.nixlore.dev>
In-Reply-To: <123108.patch.93e119866dab@nixpkgs.nixlore.dev>
References: <123108@nixpkgs.nixlore.dev> <123108.patch.93e119866dab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123108#discussion_r633721073
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/graphviz/base.nix b/pkgs/tools/graphics/graphviz/base.nix
> @@ -2,7 +2,7 @@
>  
>  { lib, stdenv, fetchFromGitLab, autoreconfHook, pkg-config, cairo, expat, flex
>  , fontconfig, gd, gettext, gts, libdevil, libjpeg, libpng, libtool, pango
> -, bison, fetchpatch, xorg ? null, ApplicationServices }:
> +, bison, fetchpatch, xorg ? null, ApplicationServices, python3 }:

```suggestion
, bison, fetchpatch, xorg, ApplicationServices, python3 }:
```
