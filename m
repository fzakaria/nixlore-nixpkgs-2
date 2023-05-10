From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf4: enable fortran and netcdf support
Date: Wed, 10 May 2023 09:47:05 +0000
Message-ID: <230845.rc1189654645@nixpkgs.nixlore.dev>
In-Reply-To: <230845.rc1188575593@nixpkgs.nixlore.dev>
References: <230845@nixpkgs.nixlore.dev> <230845.rc1188575593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230845#discussion_r1189654645
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hdf4/default.nix b/pkgs/tools/misc/hdf4/default.nix
> @@ -12,6 +12,8 @@
>  , szip
>  , javaSupport ? false
>  , jdk
> +, fortranSupport ? false

OK, defaults to false again. I am surprised how fragile this all is ^^
