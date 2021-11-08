From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.rewrite-tbd: only build on darwin
Date: Mon, 08 Nov 2021 01:02:50 +0000
Message-ID: <144990.rc744348041@nixpkgs.nixlore.dev>
In-Reply-To: <144990.rc744288391@nixpkgs.nixlore.dev>
References: <144990@nixpkgs.nixlore.dev> <144990.rc744288391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144990#discussion_r744348041
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/rewrite-tbd/default.nix b/pkgs/os-specific/darwin/rewrite-tbd/default.nix
> @@ -13,4 +13,8 @@ stdenv.mkDerivation {
>  
>    nativeBuildInputs = [ cmake pkg-config ];
>    buildInputs = [ libyaml ];
> +
> +  meta = with lib; {
> +    platform = platforms.darwin;

Added homepage attribute.
