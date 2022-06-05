From: "helium18" <helium18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grapejuice: 4.10.2 -> 5.1.1
Date: Sun, 05 Jun 2022 15:34:21 +0000
Message-ID: <176384.rc889705049@nixpkgs.nixlore.dev>
In-Reply-To: <176384.rc889704784@nixpkgs.nixlore.dev>
References: <176384@nixpkgs.nixlore.dev> <176384.rc889704784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176384#discussion_r889705049
X-GitHub-Login: helium18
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

```
error: anonymous function at /home/helium/code/pr/nixpkgs/pkgs/games/grapejuice/default.nix:1:1 called with unexpected argument 'wine'

       at /home/helium/code/pr/nixpkgs/lib/customisation.nix:69:16:

           68|     let
           69|       result = f origArgs;
             |                ^
           70|
```

without that `nix-build -A grapejuice` fails with this 
(https://discourse.nixos.org/t/cant-upgrade-nixos-unexpected-argument-specialargs/13539/2)
