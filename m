From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: 2.41.0 -> 2.42.0; added maintainer
Date: Tue, 22 Aug 2023 10:28:03 +0000
Message-ID: <250675.rc1301437224@nixpkgs.nixlore.dev>
In-Reply-To: <250675.rc1301343764@nixpkgs.nixlore.dev>
References: <250675@nixpkgs.nixlore.dev> <250675.rc1301343764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250675#discussion_r1301437224
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
> @@ -396,7 +396,7 @@ stdenv.mkDerivation (finalAttrs: {
>      '';
>  
>      platforms = lib.platforms.all;
> -    maintainers = with lib.maintainers; [ primeos wmertens globin ];
> +    maintainers = with lib.maintainers; [ primeos wmertens globin kashw2 ];

split into separate commit (https://github.com/NixOS/nixpkgs/pull/250675/commits/9124084e5ac5a31968e4b6f63e322d6bf2530866)
