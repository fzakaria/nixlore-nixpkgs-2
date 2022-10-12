From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-slicer-latest: 2.4.58.3 -> 2.4.58.5
Date: Wed, 12 Oct 2022 11:40:02 +0000
Message-ID: <195185.rc993345778@nixpkgs.nixlore.dev>
In-Reply-To: <195185.patch.8c483c5748c3@nixpkgs.nixlore.dev>
References: <195185@nixpkgs.nixlore.dev> <195185.patch.8c483c5748c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195185#discussion_r993345778
X-GitHub-Login: cab404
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

wow Merill added spacemouse support?
