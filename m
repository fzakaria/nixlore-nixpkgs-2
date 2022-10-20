From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] minetestWithPackages,minetestPackages: init (minetest bundled with mods and games, package set generated from ContentDB)
Date: Thu, 20 Oct 2022 11:42:08 +0000
Message-ID: <194749.rc1000516159@nixpkgs.nixlore.dev>
In-Reply-To: <194749.patch.b5fe77f55911@nixpkgs.nixlore.dev>
References: <194749@nixpkgs.nixlore.dev> <194749.patch.b5fe77f55911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194749#discussion_r1000516159
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minetest/packages/extra-packages.nix b/pkgs/games/minetest/packages/extra-packages.nix
> @@ -0,0 +1,43 @@
> [...]
> +      repo = "zombies";
> +      rev = "0e633a5b1c7174e73c57cb2cdd676470eab9d627";
> +      hash = "sha256-hXJIYMNz1U423qvtRT43NsdsAJsdIyHkt8rAFVnbxGE=";
> +    };
> +    meta = with lib; {
> +      description = "Zombies based on TenPlus1's Mob API";
> +      license = licenses.mit;
> +      maintainers = with maintainers; [ hllizi ];

@hllizi you are not in the nixpkgs maintainer list yet. Are you fine with me adding you or removing the zombies mod?
