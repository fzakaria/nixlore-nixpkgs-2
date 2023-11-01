From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spip: init at unstable-2023-04-19
Date: Wed, 01 Nov 2023 12:54:32 +0000
Message-ID: <247476.rc1378763629@nixpkgs.nixlore.dev>
In-Reply-To: <247476.r1708074653@nixpkgs.nixlore.dev>
References: <247476@nixpkgs.nixlore.dev> <247476.r1708074653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247476#discussion_r1378763629
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13040,6 +13040,8 @@ with pkgs;
>  
>    spicy = callPackage ../development/tools/spicy { };
>  
> +  spip = callPackage ../applications/science/biology/spip { };
> +

New packages are usually put in `pkgs/by-name`.
