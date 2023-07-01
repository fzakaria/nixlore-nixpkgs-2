From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shattered-pixel-dungeon: include XDG desktop and icon files
Date: Sat, 01 Jul 2023 18:53:10 +0000
Message-ID: <240958.rc1248929281@nixpkgs.nixlore.dev>
In-Reply-To: <240958.patch.eddeb83f1ca8@nixpkgs.nixlore.dev>
References: <240958@nixpkgs.nixlore.dev> <240958.patch.eddeb83f1ca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240958#discussion_r1248929281
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/shattered-pixel-dungeon/default.nix b/pkgs/games/shattered-pixel-dungeon/default.nix
> @@ -52,6 +53,20 @@ let
>      outputHash = "sha256-i4k5tdo07E1NJwywroaGvRjZ+/xrDp6ra+GTYwTB7uk=";
>    };
>  
> +  desktopFile = writeText "shattered-pixel-dungeon.desktop" ''

Use `makeDesktopItem`
