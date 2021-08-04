From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boost: use b2 from boost-build for building
Date: Wed, 04 Aug 2021 11:58:25 +0000
Message-ID: <132597.rc682547785@nixpkgs.nixlore.dev>
In-Reply-To: <132597.patch.43e0f0688a19@nixpkgs.nixlore.dev>
References: <132597@nixpkgs.nixlore.dev> <132597.patch.43e0f0688a19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132597#discussion_r682547785
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -1,7 +1,7 @@
>  { lib, stdenv, icu, expat, zlib, bzip2, python ? null, fixDarwinDylibNames, libiconv
> +, boost-build
>  , fetchpatch
>  , which
> -, buildPackages
>  , toolset ? /**/ if stdenv.cc.isClang  then "clang"
>              else null

```suggestion
, toolset ? if stdenv.cc.isClang  then "clang" else null
```
