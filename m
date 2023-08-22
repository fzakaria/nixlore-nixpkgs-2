From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: 2.41.0 -> 2.42.0; added maintainer
Date: Tue, 22 Aug 2023 09:28:35 +0000
Message-ID: <250675.rc1301343764@nixpkgs.nixlore.dev>
In-Reply-To: <250675.patch.9124084e5ac5@nixpkgs.nixlore.dev>
References: <250675@nixpkgs.nixlore.dev> <250675.patch.9124084e5ac5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250675#discussion_r1301343764
X-GitHub-Login: yayayayaka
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

Please split this hunk into a separate commit.
