From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinycc: 0.9.27 -> unstable-2021-10-09
Date: Sun, 10 Oct 2021 19:18:09 +0000
Message-ID: <141201.rc725684912@nixpkgs.nixlore.dev>
In-Reply-To: <141201.patch.5ec9a816d280@nixpkgs.nixlore.dev>
References: <141201@nixpkgs.nixlore.dev> <141201.patch.5ec9a816d280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141201#discussion_r725684912
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tinycc/default.nix b/pkgs/development/compilers/tinycc/default.nix
> @@ -1,36 +1,38 @@
> [...]
> -with lib;
> +{ stdenv, lib, fetchFromRepoOrCz, perl, texinfo, cctools, DarwinTools, xcbuild, which }:
>  
>  stdenv.mkDerivation rec {
>    pname = "tcc";
> -  version = "0.9.27";
> -  upstreamVersion = "release_${concatStringsSep "_" (builtins.splitVersion version)}";
> +  version = "unstable-2021-07-27";

```suggestion
  version = "unstable-2021-10-09";
```
