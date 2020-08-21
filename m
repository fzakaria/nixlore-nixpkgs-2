From: "ingenieroariel" <ingenieroariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: 1.2.1 -> 1.3.1-beta.1
Date: Fri, 21 Aug 2020 12:41:36 +0000
Message-ID: <95369.rc474671506@nixpkgs.nixlore.dev>
In-Reply-To: <95369.rc470896137@nixpkgs.nixlore.dev>
References: <95369@nixpkgs.nixlore.dev> <95369.rc470896137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95369#discussion_r474671506
X-GitHub-Login: ingenieroariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/hasura/default.nix b/pkgs/servers/hasura/default.nix
> @@ -4,13 +4,12 @@ with haskell.lib;
>  
>  let
>    # version in cabal file is invalid
> -  version = "1.2.1";
> +  version = "1.3.1-beta";
>  
> -  pkgs = haskell.packages.ghc865.override {
> +  pkgs = haskell.packages.ghc8101.override {

Hasura was updated for 8.10, I am not sure what is needed to make it work for 8.8 but I can try after the PR is in better shape.
