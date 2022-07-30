From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] indi: update and fix dependencies
Date: Sat, 30 Jul 2022 16:03:06 +0000
Message-ID: <176839.rc933852662@nixpkgs.nixlore.dev>
In-Reply-To: <176839.patch.31291f01a263@nixpkgs.nixlore.dev>
References: <176839@nixpkgs.nixlore.dev> <176839.patch.31291f01a263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176839#discussion_r933852662
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
> @@ -37,16 +38,21 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  postPatch = ''
> +    
> +
> +  patchPhase = ''
>      for f in indi-qsi/CMakeLists.txt \
>               indi-dsi/CMakeLists.txt \
>               indi-armadillo-platypus/CMakeLists.txt \

```suggestion
    indi-dsi/CMakeLists.txt \
    indi-armadillo-platypus/CMakeLists.txt \
```
please fix the spacing. We are nowhere using 8 spaces
