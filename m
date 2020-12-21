From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Mon, 21 Dec 2020 04:26:46 +0000
Message-ID: <89793.rc546502867@nixpkgs.nixlore.dev>
In-Reply-To: <89793.patch.a6681eeec3ee@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev> <89793.patch.a6681eeec3ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#discussion_r546502867
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22923,7 +22928,9 @@ in
>  
>    ncmpc = callPackage ../applications/audio/ncmpc { };
>  
> -  ncmpcpp = callPackage ../applications/audio/ncmpcpp { };
> +  ncmpcpp = callPackage ../applications/audio/ncmpcpp {
> +    stdenv = gcc9Stdenv;

https://github.com/ncmpcpp/ncmpcpp/commit/cc6fbddb3798346e20d4a694ff107b5976ab060e
