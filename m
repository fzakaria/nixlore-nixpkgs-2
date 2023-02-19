From: "dacioromero" <dacioromero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gnome-feeds: 0.16.2 -> 2.2.0
Date: Sun, 19 Feb 2023 01:56:31 +0000
Message-ID: <217060.rc1111135749@nixpkgs.nixlore.dev>
In-Reply-To: <217060.patch.e1646f61a12d@nixpkgs.nixlore.dev>
References: <217060@nixpkgs.nixlore.dev> <217060.patch.e1646f61a12d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217060#discussion_r1111135749
X-GitHub-Login: dacioromero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11230,6 +11230,10 @@ self: super: with self; {
>  
>    syncer = callPackage ../development/python-modules/syncer { };
>  
> +  syndom = callPackage ../development/python-modules/syndom {
> +    inherit (pkgs.buildPackages) meson;
> +  };

Note: this quirk threw me for a loop
