From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libidn: 1.36 -> 1.37
Date: Mon, 17 May 2021 23:42:48 +0000
Message-ID: <123330.rc633934182@nixpkgs.nixlore.dev>
In-Reply-To: <123330.patch.01dc2d9c4cba@nixpkgs.nixlore.dev>
References: <123330@nixpkgs.nixlore.dev> <123330.patch.01dc2d9c4cba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123330#discussion_r633934182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libidn/default.nix b/pkgs/development/libraries/libidn/default.nix
> @@ -1,11 +1,11 @@
>  { fetchurl, lib, stdenv, libiconv }:
>  
>  stdenv.mkDerivation rec {
> -  name = "libidn-1.36";
> +  name = "libidn-1.37";
>  
>    src = fetchurl {
>      url = "mirror://gnu/libidn/${name}.tar.gz";

```suggestion
    url = "mirror://gnu/libidn/libidn-${version}.tar.gz";
```
