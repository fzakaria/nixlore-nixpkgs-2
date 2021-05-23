From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arc_unpacker: 2019-01-28 -> 2021-05-17, add darwin build
Date: Sun, 23 May 2021 15:02:21 +0000
Message-ID: <123393.rc637559496@nixpkgs.nixlore.dev>
In-Reply-To: <123393.patch.d78143a21496@nixpkgs.nixlore.dev>
References: <123393@nixpkgs.nixlore.dev> <123393.patch.d78143a21496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123393#discussion_r637559496
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/arc_unpacker/default.nix b/pkgs/tools/archivers/arc_unpacker/default.nix
> @@ -1,29 +1,23 @@
> -{ lib, stdenv, fetchFromGitHub, cmake, makeWrapper, boost, libpng, libjpeg, zlib
> -, openssl, libwebp, catch }:
> +{ lib, stdenv, fetchFromGitHub, cmake, makeWrapper, boost, libpng, libiconv
> +, libjpeg, zlib, openssl, libwebp, catch }:
>  
>  stdenv.mkDerivation rec {
>    pname = "arc_unpacker-unstable";

```suggestion
  pname = "arc_unpacker";
```
