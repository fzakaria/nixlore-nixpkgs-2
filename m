From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.55.0 -> 1.56.0
Date: Fri, 22 Oct 2021 07:51:59 +0000
Message-ID: <142515.rc734313752@nixpkgs.nixlore.dev>
In-Reply-To: <142515.patch.6594da569b74@nixpkgs.nixlore.dev>
References: <142515@nixpkgs.nixlore.dev> <142515.patch.6594da569b74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142515#discussion_r734313752
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/1_56.nix b/pkgs/development/compilers/rust/1_56.nix
> @@ -20,12 +20,12 @@
>  } @ args:
>  
>  import ./default.nix {
> -  rustcVersion = "1.55.0";
> -  rustcSha256 = "07l28f7grdmi65naq71pbmvdd61hwcpi40ry7kp7dy7m233rldxj";
> +  rustcVersion = "1.56.0";
> +  rustcSha256 = "sha256-zQ/XLWmN6zABwY4PS/gmHY+GQgCX7vlMo6H+BH8t9D8=";

Can we please keep the base32 hash, please?

It is `0gzl5mzh9zm1ld6gkvlp0118d3qx4vw4n3wfq40k1swdd4nxf3yd` in https://github.com/NixOS/nixpkgs/pull/142521 and https://github.com/NixOS/nixpkgs/pull/142542
