From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] leptonica: 1.83.0 -> 1.83.1
Date: Sat, 01 Jul 2023 21:26:49 +0000
Message-ID: <240706.rc1248983068@nixpkgs.nixlore.dev>
In-Reply-To: <240706.r1509091455@nixpkgs.nixlore.dev>
References: <240706@nixpkgs.nixlore.dev> <240706.r1509091455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240706#discussion_r1248983068
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/leptonica/default.nix b/pkgs/development/libraries/leptonica/default.nix
> @@ -4,11 +4,12 @@
> [...]
> +  version = "1.83.1";
>  
>    src = fetchurl {
> -    url = "http://www.leptonica.org/source/${pname}-${version}.tar.gz";
> -    sha256 = "sha256-IGWR3VjPhO84CDba0TO1jJ0a+SSR9amCXDRqFiBEvP4=";
> +    url = "https://github.com/DanBloomberg/${pname}/releases/download/${version}/${pname}-${version}.tar.gz";
> +    # obsolete "http://www.leptonica.org/source/${pname}-${version}.tar.gz";
> +    sha256 = "sha256-jxhhXgdDr3339QmFxzDfzwyTVIBz0fVmIeQVaotU090=";

```suggestion
    hash = "sha256-jxhhXgdDr3339QmFxzDfzwyTVIBz0fVmIeQVaotU090=";
```
