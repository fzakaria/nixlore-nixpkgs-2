From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spip: init at unstable-2023-04-19
Date: Sun, 12 Nov 2023 22:16:38 +0000
Message-ID: <247476.rc1390494054@nixpkgs.nixlore.dev>
In-Reply-To: <247476.rc1390491260@nixpkgs.nixlore.dev>
References: <247476@nixpkgs.nixlore.dev> <247476.rc1390491260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247476#discussion_r1390494054
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13379,6 +13379,8 @@ with pkgs;
>  
>    spicy = callPackage ../development/tools/spicy { };
>  
> +  spip = callPackage ../by-name/sp/spip { };
> +

> Is that a new policy ? Are there moved later on ?

It is mentioned in the "Quick Start to Adding a Package": https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package

Eventually there will be an automated migration (#211832).

By the way, the commit message should be "spip: init at unstable-2023-04-19"
