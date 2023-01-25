From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] deepin(library): init at 20.8
Date: Wed, 25 Jan 2023 13:08:54 +0000
Message-ID: <210477.rc1086619342@nixpkgs.nixlore.dev>
In-Reply-To: <210477.rc1070557565@nixpkgs.nixlore.dev>
References: <210477@nixpkgs.nixlore.dev> <210477.rc1070557565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210477#discussion_r1086619342
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/default.nix b/pkgs/desktops/deepin/default.nix
> @@ -0,0 +1,52 @@
> +{ lib, pkgs, libsForQt5 }:
> +let
> +  functions = with pkgs.lib; rec {
> +    getPatchFrom' = commonRp:
> +      let
> +        rpstr = a: b: " --replace \"${a}\" \"${b}\"";

This functions not used yet, I will adjust this function in the future pr
This function has been removed in this pr
