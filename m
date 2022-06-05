From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grapejuice: 4.10.2 -> 5.1.1
Date: Sun, 05 Jun 2022 15:36:19 +0000
Message-ID: <176384.rc889705235@nixpkgs.nixlore.dev>
In-Reply-To: <176384.rc889704784@nixpkgs.nixlore.dev>
References: <176384@nixpkgs.nixlore.dev> <176384.rc889704784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176384#discussion_r889705235
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/grapejuice/default.nix b/pkgs/games/grapejuice/default.nix
> @@ -9,21 +10,21 @@
> [...]
>  , xdg-user-dirs
> -, wine
> +, gettext
>  , winetricks
> -, pciutils
> -, glxinfo
> +, wineWowPackages
> +, ...

remove the wine override in all-packages.nix from grapejuice
