From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/direnv: init
Date: Thu, 29 Sep 2022 19:37:01 +0000
Message-ID: <192667.rc983951121@nixpkgs.nixlore.dev>
In-Reply-To: <192667.rc979811832@nixpkgs.nixlore.dev>
References: <192667@nixpkgs.nixlore.dev> <192667.rc979811832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192667#discussion_r983951121
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nix-direnv/default.nix b/pkgs/tools/misc/nix-direnv/default.nix
> @@ -26,6 +26,9 @@ stdenv.mkDerivation rec {
>    installPhase = ''
>      runHook preInstall
>      install -m500 -D direnvrc $out/share/nix-direnv/direnvrc
> +
> +    # Allows NixOS to set DIRENV_CONFIG to /run/current-system/sw/share/direnv and have direnv load this

I created a direnv PR for this: https://github.com/direnv/direnv/pull/990
