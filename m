From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove nand0p as maintainer
Date: Fri, 14 May 2021 14:24:39 +0000
Message-ID: <122994.rc632564611@nixpkgs.nixlore.dev>
In-Reply-To: <122994.patch.7bd65d54f772@nixpkgs.nixlore.dev>
References: <122994@nixpkgs.nixlore.dev> <122994.patch.7bd65d54f772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122994#discussion_r632564611
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/flam3/default.nix b/pkgs/tools/graphics/flam3/default.nix
> @@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "Cosmic recursive fractal flames";
>      homepage = "https://flam3.com/";
> -    maintainers = [ maintainers.nand0p ];
> +    maintainers = [ maintainers.];

```suggestion
    maintainers = with maintainers; [ ];
```
