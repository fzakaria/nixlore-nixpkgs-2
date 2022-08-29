From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whitesur-icon-theme: 2022-05-11 -> 2022-08-30
Date: Mon, 29 Aug 2022 20:03:53 +0000
Message-ID: <188853.rc957746937@nixpkgs.nixlore.dev>
In-Reply-To: <188853.patch.9bf849a06fee@nixpkgs.nixlore.dev>
References: <188853@nixpkgs.nixlore.dev> <188853.patch.9bf849a06fee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188853#discussion_r957746937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/whitesur-icon-theme/default.nix b/pkgs/data/icons/whitesur-icon-theme/default.nix
> @@ -6,23 +6,24 @@
> [...]
>  let
>    pname = "Whitesur-icon-theme";
>  in
>  lib.checkListOfEnum "${pname}: theme variants" [ "default" "purple" "pink" "red" "orange" "yellow" "green" "grey" "nord" "all" ] themeVariants
>  
> -stdenvNoCC.mkDerivation rec {
> +  stdenvNoCC.mkDerivation
> +rec {

I am not sure what happened here but can you revert the formatting?
