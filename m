From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fixes for cross-compilation
Date: Mon, 15 Aug 2022 12:59:45 +0000
Message-ID: <186564.rc945700381@nixpkgs.nixlore.dev>
In-Reply-To: <186564.patch.c6568adb0051@nixpkgs.nixlore.dev>
References: <186564@nixpkgs.nixlore.dev> <186564.patch.c6568adb0051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186564#discussion_r945700381
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ecl/16.1.2.nix b/pkgs/development/compilers/ecl/16.1.2.nix
> @@ -25,10 +25,9 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-LUgrGgpPvV2IFDRRcDInnYCMtkBeIt2R721zNTRGS5k=";
>    };
>  
> -  nativeBuildInputs = [ autoconf automake ];
> +  nativeBuildInputs = [ autoconf automake makeWrapper ];
>    buildInputs = [
>      libtool

```suggestion
  nativeBuildInputs = [
    autoconf
    automake
    libtool
    makeWrapper
```
