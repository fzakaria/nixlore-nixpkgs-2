From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix(cemu): add ltcg, build with gcc9Stdenv
Date: Sat, 06 Nov 2021 19:14:04 +0000
Message-ID: <144889.rc744158805@nixpkgs.nixlore.dev>
In-Reply-To: <144889.rc744156553@nixpkgs.nixlore.dev>
References: <144889@nixpkgs.nixlore.dev> <144889.rc744156553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144889#discussion_r744158805
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/cemu/default.nix b/pkgs/applications/science/math/cemu/default.nix
> @@ -38,8 +39,13 @@ mkDerivation rec {
>      libpng_apng
>    ];
>  
> +  patches = [
> +    ./stdexcept.patch

I just pushed changes that build without patching, by using gcc9Stdenv.
