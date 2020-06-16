From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.tsun: add typescript dependency
Date: Tue, 16 Jun 2020 07:47:00 +0000
Message-ID: <90326.rc440651848@nixpkgs.nixlore.dev>
In-Reply-To: <90326.rc440643389@nixpkgs.nixlore.dev>
References: <90326@nixpkgs.nixlore.dev> <90326.rc440643389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90326#discussion_r440651848
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -131,6 +131,14 @@ let
>        '';
>      };
>  
> +    tsun-bin = super.tsun.overrideAttrs (oldAttrs: {

To be honest, i didn't look at tsun itself before trying it, while reviewing. @Mic92 you are right. tsun is not intended to be used as library.
