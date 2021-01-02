From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: formatted with nixpkgs-fmt
Date: Sat, 02 Jan 2021 15:39:18 +0000
Message-ID: <95050.rc550892936@nixpkgs.nixlore.dev>
In-Reply-To: <95050.rc467760068@nixpkgs.nixlore.dev>
References: <95050@nixpkgs.nixlore.dev> <95050.rc467760068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95050#discussion_r550892936
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
> @@ -33,29 +33,31 @@ let
>        ${cfg.extraConfig}
>  
>        ${ concatMapStrings
> -          ({ name, file, master ? true, slaves ? [], masters ? [], extraConfig ? "" }:
> +      (
> +        { name, file, master ? true, slaves ? [], masters ? [], extraConfig ? "" }:

This was fixed with a newer version of nixpkgs-fmt
