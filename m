From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] assaultcube: 1.2.0.2 -> 1.3.0.2
Date: Tue, 26 Apr 2022 11:15:41 +0000
Message-ID: <169975.rc858589495@nixpkgs.nixlore.dev>
In-Reply-To: <169975.patch.ab968d7dd0df@nixpkgs.nixlore.dev>
References: <169975@nixpkgs.nixlore.dev> <169975.patch.ab968d7dd0df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169975#discussion_r858589495
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/assaultcube/default.nix b/pkgs/games/assaultcube/default.nix
> @@ -1,27 +1,50 @@
> [...]
> +  , libogg
> +  , libvorbis
> +  , SDL2
> +  , SDL2_image
> +  , makeWrapper
> +  , zlib
> +  , file
> +  , client ? true, server ? true

```suggestion
{ lib
, stdenv
, fetchFromGitHub
, makeDesktopItem
, openal
, pkg-config
, libogg
, libvorbis
, SDL2
, SDL2_image
, makeWrapper
, zlib
, file
, client ? true, server ? true
```
