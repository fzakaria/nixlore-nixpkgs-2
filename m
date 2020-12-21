From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Mon, 21 Dec 2020 04:28:03 +0000
Message-ID: <89793.rc546503153@nixpkgs.nixlore.dev>
In-Reply-To: <89793.patch.a6681eeec3ee@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev> <89793.patch.a6681eeec3ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#discussion_r546503153
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19255,7 +19257,9 @@ in
>  
>    sysklogd = callPackage ../os-specific/linux/sysklogd { };
>  
> -  syslinux = callPackage ../os-specific/linux/syslinux { };
> +  syslinux = callPackage ../os-specific/linux/syslinux {
> +    stdenv = gcc9Stdenv;

https://bugs.gentoo.org/705730
https://gitweb.gentoo.org/repo/gentoo.git/commit/?id=8284530f4bd86a38b9867f847bd844f5d8d08e87
