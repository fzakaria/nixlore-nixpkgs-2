From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spip: init at unstable-2023-04-19
Date: Sun, 12 Nov 2023 22:19:29 +0000
Message-ID: <247476.rc1390494668@nixpkgs.nixlore.dev>
In-Reply-To: <247476.rc1390491260@nixpkgs.nixlore.dev>
References: <247476@nixpkgs.nixlore.dev> <247476.rc1390491260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247476#discussion_r1390494668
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

Oh and I meant that you could omit the change to all-packages.nix. Packages in pkgs/by-name are automatically picked up.
