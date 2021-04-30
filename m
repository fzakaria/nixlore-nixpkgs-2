From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zellij: 0.5.1 -> 0.6.0
Date: Fri, 30 Apr 2021 07:45:16 +0000
Message-ID: <121201.rc623681914@nixpkgs.nixlore.dev>
In-Reply-To: <121201.patch.29432ca696f3@nixpkgs.nixlore.dev>
References: <121201@nixpkgs.nixlore.dev> <121201.patch.29432ca696f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121201#discussion_r623681914
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zellij/default.nix b/pkgs/tools/misc/zellij/default.nix
> @@ -22,13 +22,17 @@ rustPlatform.buildRustPackage rec {
> [...]
>    '';
>  
>    meta = with lib; {
>      description = "A terminal workspace with batteries included";
>      homepage = "https://zellij.dev/";
>      license = with licenses; [ mit ];
> -    maintainers = with maintainers; [ therealansh ];
> +    maintainers = with maintainers; [ therealansh _0x4A6F ];

This is a tiny thing, but usually, updating a package and adding a maintainer is done in a separate commit.
