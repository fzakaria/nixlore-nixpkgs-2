From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manaplus: init at 1.9.3.23
Date: Sun, 20 Dec 2020 13:40:28 +0000
Message-ID: <107245.rc546378726@nixpkgs.nixlore.dev>
In-Reply-To: <107245.patch.a59c33f33a80@nixpkgs.nixlore.dev>
References: <107245@nixpkgs.nixlore.dev> <107245.patch.a59c33f33a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107245#discussion_r546378726
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/manaplus/default.nix b/pkgs/games/manaplus/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, lib, fetchurl, SDL2, SDL2_image, SDL2_ttf, SDL2_mixer, SDL2_net,
> +SDL2_gfx, zlib, physfs, curl, libxml2, libpng, pkgconfig, mesa, autoreconfHook
> +}:
> +stdenv.mkDerivation rec {
> +  version = "1.9.3.23";
> +  name = "manaplus-" + version;

```suggestion
  pname = "manaplus";
  version = "1.9.3.23";
```
