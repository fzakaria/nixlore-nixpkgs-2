From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixgame: init at 0.10.9
Date: Sat, 29 Apr 2023 15:56:48 +0000
Message-ID: <228934.rc1181095903@nixpkgs.nixlore.dev>
In-Reply-To: <228934@nixpkgs.nixlore.dev>
References: <228934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228934#discussion_r1181095903
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/lix/default.nix b/pkgs/games/lix/default.nix
> @@ -0,0 +1,144 @@
> +{ stdenv, lib, makeWrapper, fetchgit, fetchurl, fetchzip, removeReferencesTo, dub, ldc, allegro5, enet, pkg-config }:

```
{ lib
, stdenv
, fetchzip
, fetchurl
, dub
, ldc
, makeWrapper
, pkg-config
, allegro5
, enet
}
```
 and so on. I've been blamed for a lot of times.
`fetchgit` seems not used.
