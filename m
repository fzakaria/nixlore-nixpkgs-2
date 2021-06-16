From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eplot: 2.07 -> 2.09
Date: Wed, 16 Jun 2021 01:45:18 +0000
Message-ID: <126937.rc652285603@nixpkgs.nixlore.dev>
In-Reply-To: <126937.patch.0c83417b0638@nixpkgs.nixlore.dev>
References: <126937@nixpkgs.nixlore.dev> <126937.patch.0c83417b0638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126937#discussion_r652285603
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/eplot/default.nix b/pkgs/tools/graphics/eplot/default.nix
> @@ -1,7 +1,7 @@
>  { lib, stdenv, fetchurl, gnuplot, ruby }:
>  
>  stdenv.mkDerivation {
> -  name = "eplot-2.07";
> +  name = "eplot-2.09";

```suggestion
  pname = "eplot";
  version = "2.09";
```
