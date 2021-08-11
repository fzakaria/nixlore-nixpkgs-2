From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bash: upgrade default version to 5
Date: Wed, 11 Aug 2021 14:04:30 +0000
Message-ID: <133495.rc686864524@nixpkgs.nixlore.dev>
In-Reply-To: <133495.rc686766382@nixpkgs.nixlore.dev>
References: <133495@nixpkgs.nixlore.dev> <133495.rc686766382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133495#discussion_r686864524
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10507,20 +10507,20 @@ with pkgs;
> [...]
> -  bashInteractive_5 = lowPrio (callPackage ../shells/bash/5.1.nix {
> +  bashInteractive = lowPrio (callPackage ../shells/bash/5.1.nix {
>      binutils = stdenv.cc.bintools;
>      interactive = true;
>      withDocs = true;
>    });
>  
>    # WARNING: this attribute is used by nix-shell so it shouldn't be removed/renamed

thank you
