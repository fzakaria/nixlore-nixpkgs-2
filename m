From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/inspect.nix: replace isPowerPC with isPower32BigEndian
Date: Thu, 28 Apr 2022 11:53:33 +0000
Message-ID: <168113.rc860799049@nixpkgs.nixlore.dev>
In-Reply-To: <168113.patch.c0085404bd9d@nixpkgs.nixlore.dev>
References: <168113@nixpkgs.nixlore.dev> <168113.patch.c0085404bd9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168113#discussion_r860799049
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.2.2.nix b/pkgs/development/compilers/ghc/9.2.2.nix
> @@ -13,7 +13,7 @@
>    libffi ? null
>  
>  , useLLVM ? !(stdenv.targetPlatform.isx86
> -              || stdenv.targetPlatform.isPowerPC
> +              || stdenv.targetPlatform.isPower32BigEndian

```suggestion
              || stdenv.targetPlatform.isPower
```
