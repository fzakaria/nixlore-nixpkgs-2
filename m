From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf4: enable fortran and netcdf support
Date: Tue, 09 May 2023 14:21:29 +0000
Message-ID: <230845.rc1188682527@nixpkgs.nixlore.dev>
In-Reply-To: <230845.rc1188575593@nixpkgs.nixlore.dev>
References: <230845@nixpkgs.nixlore.dev> <230845.rc1188575593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230845#discussion_r1188682527
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hdf4/default.nix b/pkgs/tools/misc/hdf4/default.nix
> @@ -12,6 +12,8 @@
>  , szip
>  , javaSupport ? false
>  , jdk
> +, fortranSupport ? false

Ok, sorry, correction: the `fortestF` test fails on `aarch64-linux` for `hdf4`. Maybe the better default is `false` to not cause a big breakage on ARM.
