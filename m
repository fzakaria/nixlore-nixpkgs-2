From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openloco: init at 23.02
Date: Wed, 22 Feb 2023 01:01:36 +0000
Message-ID: <217559.rc1113720147@nixpkgs.nixlore.dev>
In-Reply-To: <217559.patch.d6942e22f194@nixpkgs.nixlore.dev>
References: <217559@nixpkgs.nixlore.dev> <217559.patch.d6942e22f194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217559#discussion_r1113720147
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openloco/default.nix b/pkgs/games/openloco/default.nix
> @@ -0,0 +1,32 @@
> +{ fetchFromGitHub, lib, stdenv, cmake, libpng, libzip, openal, SDL2, yaml-cpp, span-lite, gtest, pkg-config }:

```suggestion
{ lib
, stdenv
, fetchFromGitHub
, SDL2
, cmake
, gtest
, libpng
, libzip
, openal
, pkg-config 
, span-lite
, yaml-cpp
}:
```
