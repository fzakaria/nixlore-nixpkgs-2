From: "rei284" <rei284@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-cursors: unstable-2022-08-23 -> 0.2.0
Date: Sat, 24 Dec 2022 12:32:16 +0000
Message-ID: <207094.rc1056812558@nixpkgs.nixlore.dev>
In-Reply-To: <207094.rc1056806970@nixpkgs.nixlore.dev>
References: <207094@nixpkgs.nixlore.dev> <207094.rc1056806970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207094#discussion_r1056812558
X-GitHub-Login: rei284
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/catppuccin-cursors/default.nix b/pkgs/data/icons/catppuccin-cursors/default.nix
> @@ -15,60 +13,39 @@ let
> [...]
> -    export HOME="$NIX_BUILD_ROOT"
> -  '';
> -
>    installPhase = ''
> -    runHook preInstall
> -
> -    for output in $outputs; do
> +      for output in $outputs; do

Heh whoops i forgot i removed the hooks.
