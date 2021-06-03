From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liquidwar: fix build
Date: Thu, 03 Jun 2021 14:17:49 +0000
Message-ID: <125480.rc644833209@nixpkgs.nixlore.dev>
In-Reply-To: <125480.patch.ced07f41360e@nixpkgs.nixlore.dev>
References: <125480@nixpkgs.nixlore.dev> <125480.patch.ced07f41360e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125480#discussion_r644833209
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/liquidwar/default.nix b/pkgs/games/liquidwar/default.nix
> @@ -3,7 +3,8 @@
>  , expat, gettext, perl, guile
>  , SDL, SDL_image, SDL_mixer, SDL_ttf
>  , curl, sqlite, libtool, readline
> -, libogg, libvorbis, libcaca, csound, cunit } :
> +, libogg, libvorbis, libcaca, csound, cunit
> +, pkg-config } :

```suggestion
, libogg, libvorbis, libcaca, csound, cunit
, pkg-config }:
```
