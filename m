From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: 20200922 -> 20210122
Date: Sun, 31 Jan 2021 22:55:25 +0000
Message-ID: <111499.rc567497774@nixpkgs.nixlore.dev>
In-Reply-To: <111499.patch.dc90d1381f23@nixpkgs.nixlore.dev>
References: <111499@nixpkgs.nixlore.dev> <111499.patch.dc90d1381f23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111499#discussion_r567497774
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/parallel/default.nix b/pkgs/tools/misc/parallel/default.nix
> @@ -1,21 +1,13 @@
> [...]
> +{ fetchurl, lib, stdenv, perl, makeWrapper, procps }:
>  
>  stdenv.mkDerivation rec {
> -  name = "parallel-20200922";
> +  name = "parallel-20210122";
>  
>    src = fetchurl {
>      url = "mirror://gnu/parallel/${name}.tar.bz2";

```suggestion
    url = "mirror://gnu/parallel/${pname}-${version}.tar.bz2";
```
