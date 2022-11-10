From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.59 -> 0.3.60
Date: Thu, 10 Nov 2022 22:39:41 +0000
Message-ID: <200551.rc1019675203@nixpkgs.nixlore.dev>
In-Reply-To: <200551.rc1019674602@nixpkgs.nixlore.dev>
References: <200551@nixpkgs.nixlore.dev> <200551.rc1019674602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200551#discussion_r1019675203
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -107,10 +106,10 @@ let
> [...]
>        ./0095-spa-data-dir.patch
>  
> -      # remove when updating to 0.3.60
> -      (fetchpatch { # filter-chain: iterate the port correctly
> -        url = "https://gitlab.freedesktop.org/pipewire/pipewire/-/commit/94a64268613adac8ef6f3e6c1f04468220540d00.patch";
> -        sha256 = "sha256-IDTB7NgadgR3vKv97Nvd9pBfnOnMi21YsvLdD1Ew7HE=";
> +      # FIXME: remove in 0.3.61
> +      (fetchpatch {

It was recommended on Matrix and also on the DISTROS entry in the changelog.
