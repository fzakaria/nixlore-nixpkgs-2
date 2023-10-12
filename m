From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: update desktop icon
Date: Thu, 12 Oct 2023 01:00:03 +0000
Message-ID: <260553.rc1355925371@nixpkgs.nixlore.dev>
In-Reply-To: <260553.patch.726105095b66@nixpkgs.nixlore.dev>
References: <260553@nixpkgs.nixlore.dev> <260553.patch.726105095b66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260553#discussion_r1355925371
X-GitHub-Login: MikaelFangel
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

The original URL provides the new application logo and the hash is also correct.
```suggestion
    url = "https://obsidian.md/images/obsidian-logo-gradient.svg";
    hash = "sha256-EZsBuWyZ9zYJh0LDKfRAMTtnY70q6iLK/ggXlplDEoA=";
```

You can validate the Obisidian build actually returns the correct icon by running nix-build -A obisidan and then go into the directory called `result/share/icons/hicolor/128x128/apps/obsidian.png`
