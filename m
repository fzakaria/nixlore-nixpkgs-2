From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: add uutils-coreutils stdenv
Date: Sat, 06 Nov 2021 11:56:51 +0000
Message-ID: <116274.rc744117096@nixpkgs.nixlore.dev>
In-Reply-To: <116274@nixpkgs.nixlore.dev>
References: <116274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116274#discussion_r744117096
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/uutils-coreutils/default.nix b/pkgs/tools/misc/uutils-coreutils/default.nix
> @@ -1,33 +1,47 @@
> [...]
>      repo = "coreutils";
> -    rev = version;
> -    sha256 = "sha256-XI6061nCVyL8Q1s+QH75IesneJNhbhxGnILZxQCa5LU=";
> +    rev = "eae8c72793f0aa7a507e4c7a36e3cb8494ff581e";
> +    sha256 = "sha256-N2CuMkhYFKsvshHXDVqe0itYuS+a9njathBjj3N/RGI=";
>    };
>  
> +  # second replace can be removed when https://github.com/uutils/coreutils/pull/2491 is merged

This is merged now I think?
