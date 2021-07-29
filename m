From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc-select: init at 0.2.1
Date: Thu, 29 Jul 2021 13:54:25 +0000
Message-ID: <131943.rc679173533@nixpkgs.nixlore.dev>
In-Reply-To: <131943.patch.8825561ed36c@nixpkgs.nixlore.dev>
References: <131943@nixpkgs.nixlore.dev> <131943.patch.8825561ed36c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131943#discussion_r679173533
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8150,6 +8150,8 @@ in {
>  
>    solax = callPackage ../development/python-modules/solax { };
>  
> +  solc-select = callPackage ../development/python-modules/solc-select { };

Is this a library or a cli tool? If the later we do not need an entry here.
