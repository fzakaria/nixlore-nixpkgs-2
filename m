From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: formatted with nixpkgs-fmt
Date: Mon, 10 Aug 2020 10:03:56 +0000
Message-ID: <95050.rc467803604@nixpkgs.nixlore.dev>
In-Reply-To: <95050.rc467760068@nixpkgs.nixlore.dev>
References: <95050@nixpkgs.nixlore.dev> <95050.rc467760068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95050#discussion_r467803604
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

might be related to this?
https://github.com/nix-community/nixpkgs-fmt/issues/126
