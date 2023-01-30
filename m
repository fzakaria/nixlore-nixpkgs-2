From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itchiodl: init at 2.1.2
Date: Mon, 30 Jan 2023 08:30:46 +0000
Message-ID: <212632.rc1090304162@nixpkgs.nixlore.dev>
In-Reply-To: <212632.rc1089572994@nixpkgs.nixlore.dev>
References: <212632@nixpkgs.nixlore.dev> <212632.rc1089572994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212632#discussion_r1090304162
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3248,6 +3248,8 @@ with pkgs;
>  
>    itch = callPackage ../games/itch {};
>  
> +  itchiodl = callPackage ../games/itchiodl { };

A download tool, but so are `itch` and `steam` (well, they are launchers, but still). `minigalaxy` on the other hand is in `applications/misc`, but I decided to go with the majority
