From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: update desktop icon
Date: Sat, 14 Oct 2023 03:21:12 +0000
Message-ID: <260553.rc1359102749@nixpkgs.nixlore.dev>
In-Reply-To: <260553.rc1355925371@nixpkgs.nixlore.dev>
References: <260553@nixpkgs.nixlore.dev> <260553.rc1355925371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260553#discussion_r1359102749
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/obsidian/default.nix b/pkgs/applications/misc/obsidian/default.nix
> @@ -29,8 +29,8 @@ let
>    };
>  
>    icon = fetchurl {
> -    url = "https://obsidian.md/images/obsidian-logo-gradient.svg";
> -    hash = "sha256-EZsBuWyZ9zYJh0LDKfRAMTtnY70q6iLK/ggXlplDEoA=";
> +    url = "https://forum.obsidian.md/uploads/default/original/3X/9/f/9f1b5b46aed533f5386cf276ab2cdce48cbd2e25.png";
> +    hash = "sha256-GujZZXexbv7aYCzZ7uRvX1uhOQ7vU9+SaGc4ht0qzhI=";

> It's the new logo, but it's lacking the dark background. I debated finding a version that had the BG.. but I couldn't find one that seemed "official" - at least not as official as the svg I used.
> 
> I am not really opposed to using the one with the BG if it looks good for the various resolutions.

What would you think about using the icon from the Flathub repo

https://github.com/flathub/md.obsidian.Obsidian/blob/39967372569993c60d69aeedfb027bc1b56d9586/md.obsidian.Obsidian.png?raw=true
