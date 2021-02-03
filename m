From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: regenerate with node2nix 1.9.0
Date: Wed, 03 Feb 2021 18:06:54 +0000
Message-ID: <110813.rc569633328@nixpkgs.nixlore.dev>
In-Reply-To: <110813.r582653934@nixpkgs.nixlore.dev>
References: <110813@nixpkgs.nixlore.dev> <110813.r582653934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110813#discussion_r569633328
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -153,7 +153,7 @@ let
>        }) mkDerivation;
>  
>        # Slated for deprecation in 21.11
> -      lib = builtins.trace
> +      lib = throw #builtins.trace

This needs to be reverted.
