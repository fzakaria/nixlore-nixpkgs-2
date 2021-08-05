From: "arcz" <arcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc-select: init at 0.2.1
Date: Thu, 05 Aug 2021 10:22:43 +0000
Message-ID: <131943.rc683326844@nixpkgs.nixlore.dev>
In-Reply-To: <131943.rc679173533@nixpkgs.nixlore.dev>
References: <131943@nixpkgs.nixlore.dev> <131943.rc679173533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131943#discussion_r683326844
X-GitHub-Login: arcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8150,6 +8150,8 @@ in {
>  
>    solax = callPackage ../development/python-modules/solax { };
>  
> +  solc-select = callPackage ../development/python-modules/solc-select { };

It's a cli too for now, I removed it, can be readded if something depends on it
