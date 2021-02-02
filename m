From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinball: init at 0.3.20201218
Date: Tue, 02 Feb 2021 19:01:42 +0000
Message-ID: <111668.rc568855724@nixpkgs.nixlore.dev>
In-Reply-To: <111668.patch.52c623bc8cfb@nixpkgs.nixlore.dev>
References: <111668@nixpkgs.nixlore.dev> <111668.patch.52c623bc8cfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111668#discussion_r568855724
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/pinball/default.nix b/pkgs/games/pinball/default.nix
> @@ -0,0 +1,40 @@
> +{ lib, stdenv, fetchurl, autoreconfHook, pkg-config
> +, libglvnd, SDL, SDL_image, SDL_mixer, xlibs

```suggestion
, libglvnd, SDL, SDL_image, SDL_mixer, xorg
```
