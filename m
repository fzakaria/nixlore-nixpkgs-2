From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srb2: 2.2.11 -> 2.2.13
Date: Sat, 30 Sep 2023 11:52:05 +0000
Message-ID: <254964.rc1341950220@nixpkgs.nixlore.dev>
In-Reply-To: <254964.patch.7e5d326ad391@nixpkgs.nixlore.dev>
References: <254964@nixpkgs.nixlore.dev> <254964.patch.7e5d326ad391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254964#discussion_r1341950220
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/srb2/default.nix b/pkgs/games/srb2/default.nix
> @@ -77,8 +77,10 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    patches = [
> -    # Fix unknown command "CPMAddPackage" by not using Ccache.cmake
> +    # Make the build work without internet connectivity
> +    # See: https://build.opensuse.org/request/show/1109889
>      ./cmake.patch
> +    ./thirdparty.patch

And this, can we fetchpatch this from opensuse maybe?
