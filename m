From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alttab: `doCheck`+`gpl3Plus`
Date: Thu, 18 Mar 2021 18:50:39 +0000
Message-ID: <116405.rc597152739@nixpkgs.nixlore.dev>
In-Reply-To: <116405.patch.532ba32490aa@nixpkgs.nixlore.dev>
References: <116405@nixpkgs.nixlore.dev> <116405.patch.532ba32490aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116405#discussion_r597152739
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/alttab/default.nix b/pkgs/tools/X11/alttab/default.nix
> @@ -35,10 +35,22 @@ stdenv.mkDerivation rec {
> [...]
>    enableParallelBuilding = true;
>  
> +  doCheck = true;
> +
> +  checkInputs = [
> +    coreutils
> +    procps
> +    python38Packages.xvfbwrapper

```suggestion
    python3Packages.xvfbwrapper
```
