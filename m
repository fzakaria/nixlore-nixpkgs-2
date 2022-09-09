From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smlnj: 110.95 -> 110.99.3
Date: Fri, 09 Sep 2022 22:47:07 +0000
Message-ID: <190186.rc967526136@nixpkgs.nixlore.dev>
In-Reply-To: <190186.patch.c538c9284b10@nixpkgs.nixlore.dev>
References: <190186@nixpkgs.nixlore.dev> <190186.patch.c538c9284b10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190186#discussion_r967526136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/smlnj/default.nix b/pkgs/development/compilers/smlnj/default.nix
> @@ -1,45 +1,45 @@
>  { lib, stdenv, fetchurl, Libsystem }:
>  let
> -  version = "110.95";
> +  version = "110.99.3";
>    baseurl = "http://smlnj.cs.uchicago.edu/dist/working/${version}";

```suggestion
  baseurl = "https://smlnj.org/dist/working/${version}";
```
