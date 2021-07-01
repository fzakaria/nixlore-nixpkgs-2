From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] change various expressions to use pname and version
Date: Thu, 01 Jul 2021 05:26:20 +0000
Message-ID: <128843.rc661984602@nixpkgs.nixlore.dev>
In-Reply-To: <128843.patch.5ec78c03ce0e@nixpkgs.nixlore.dev>
References: <128843@nixpkgs.nixlore.dev> <128843.patch.5ec78c03ce0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128843#discussion_r661984602
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/mfcl2700dncupswrapper/default.nix b/pkgs/misc/cups/drivers/mfcl2700dncupswrapper/default.nix
> @@ -1,10 +1,12 @@
>  { coreutils, dpkg, fetchurl, gnugrep, gnused, makeWrapper, mfcl2700dnlpr, perl, lib, stdenv }:
>  
>  stdenv.mkDerivation rec {
> -  name = "mfcl2700dncupswrapper-${meta.version}";
> +
> +  pname = "mfcl2700dncupswrapper";

```suggestion
  pname = "mfcl2700dncupswrapper";
```
