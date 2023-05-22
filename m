From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/scripts/check-hydra-by-maintainer: don't check aliases
Date: Mon, 22 May 2023 22:55:44 +0000
Message-ID: <233505.rc1201267541@nixpkgs.nixlore.dev>
In-Reply-To: <233505.rc1201252903@nixpkgs.nixlore.dev>
References: <233505@nixpkgs.nixlore.dev> <233505.rc1201252903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233505#discussion_r1201267541
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update.nix b/maintainers/scripts/update.nix
> @@ -17,9 +17,9 @@
>  
>  let
>    pkgs = import ./../../default.nix (
> -    if include-overlays == false then
> +    if !include-overlays then

dropped that commit
