From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 16:08:05 +0000
Message-ID: <126993.rc652838633@nixpkgs.nixlore.dev>
In-Reply-To: <126993.patch.3c12e95ad183@nixpkgs.nixlore.dev>
References: <126993@nixpkgs.nixlore.dev> <126993.patch.3c12e95ad183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126993#discussion_r652838633
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mtdev/default.nix b/pkgs/development/libraries/mtdev/default.nix
> @@ -1,10 +1,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "mtdev-1.1.6";
> +  pname = "mtdev";
> +  version = "1.1.6";
>  
>    src = fetchurl {
> -    url = "http://bitmath.org/code/mtdev/${name}.tar.bz2";
> +    url = "http://bitmath.org/code/mtdev/${pname}-${version}.tar.bz2";

```suggestion
    url = "https://bitmath.org/code/mtdev/${pname}-${version}.tar.bz2";
```
