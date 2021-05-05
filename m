From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucx: 1.9.0 -> 1.10.0
Date: Wed, 05 May 2021 21:08:44 +0000
Message-ID: <121833.rc626898319@nixpkgs.nixlore.dev>
In-Reply-To: <121833.patch.8253affdceca@nixpkgs.nixlore.dev>
References: <121833@nixpkgs.nixlore.dev> <121833.patch.8253affdceca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121833#discussion_r626898319
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ucx/default.nix b/pkgs/development/libraries/ucx/default.nix
> @@ -3,7 +3,7 @@
>  }:
>  
>  let
> -  version = "1.9.0";
> +  version = "1.10.0";
>  
>  in stdenv.mkDerivation {
>    name = "ucx-${version}";

```suggestion
stdenv.mkDerivation rec {
  pname = "ucx";
  version = "1.10.0";
```
