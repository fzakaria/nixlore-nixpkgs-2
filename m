From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin: 1.4.21 -> 1.4.32
Date: Wed, 14 Apr 2021 12:34:54 +0000
Message-ID: <119410.rc613206057@nixpkgs.nixlore.dev>
In-Reply-To: <119410.patch.6bffd187eb0b@nixpkgs.nixlore.dev>
References: <119410@nixpkgs.nixlore.dev> <119410.patch.6bffd187eb0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119410#discussion_r613206057
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/kotlin/default.nix b/pkgs/development/compilers/kotlin/default.nix
> @@ -1,14 +1,14 @@
>  { lib, stdenv, fetchurl, makeWrapper, jre, unzip }:
>  
>  let
> -  version = "1.4.21";
> +  version = "1.4.32";
>  in stdenv.mkDerivation {
>    inherit version;
>    pname = "kotlin";

```suggestion
stdenv.mkDerivation rec {
  pname = "kotlin";
  version = "1.4.32";
```
