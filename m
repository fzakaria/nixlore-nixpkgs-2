From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Replace transfig with fig2dev
Date: Thu, 10 Feb 2022 09:47:12 +0000
Message-ID: <156420.rc803485121@nixpkgs.nixlore.dev>
In-Reply-To: <156420.patch.e8f3914985b2@nixpkgs.nixlore.dev>
References: <156420@nixpkgs.nixlore.dev> <156420.patch.e8f3914985b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156420#discussion_r803485121
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10870,9 +10870,7 @@ with pkgs;
>  
>    ts = callPackage ../tools/system/ts { };
>  
> -  transfig = callPackage ../tools/graphics/transfig {
> -    libpng = libpng12;
> -  };
> +  transfig = fig2dev;

Please move this to aliases.nix.
