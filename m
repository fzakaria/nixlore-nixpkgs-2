From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-slicer-latest: 2.4.58.3 -> 2.4.58.5
Date: Fri, 14 Oct 2022 13:36:01 +0000
Message-ID: <195185.rc995769956@nixpkgs.nixlore.dev>
In-Reply-To: <195185.rc993345778@nixpkgs.nixlore.dev>
References: <195185@nixpkgs.nixlore.dev> <195185.rc993345778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195185#discussion_r995769956
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/super-slicer.nix b/pkgs/applications/misc/prusa-slicer/super-slicer.nix
> @@ -48,6 +48,10 @@ let
>        "-DSLIC3R_BUILD_TESTS=0"
>      ];
>  
> +    buildInputs = super.buildInputs ++ [
> +      libspnav

looks like it :) sadly it doesn't compile due to boost issues. I hope I find a working patch.
