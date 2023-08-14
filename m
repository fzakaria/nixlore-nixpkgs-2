From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud: 27.0.1 -> 27.0.2, 26.0.4 -> 26.0.5, 25.0.9 -> 25.0.10; update apps
Date: Mon, 14 Aug 2023 21:32:01 +0000
Message-ID: <249123.rc1293989477@nixpkgs.nixlore.dev>
In-Reply-To: <249123.rc1293846773@nixpkgs.nixlore.dev>
References: <249123@nixpkgs.nixlore.dev> <249123.rc1293846773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249123#discussion_r1293989477
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/26.json b/pkgs/servers/nextcloud/packages/26.json
> @@ -110,18 +110,18 @@
> [...]
>        "agpl"
>      ]
>    },
>    "maps": {
> -    "sha256": "12dg1bklv2jhmj5dnz4ram6zvgf8kipfz77g1lcn77fyhzqw6y1z",
> -    "url": "https://github.com/nextcloud/maps/releases/download/v1.1.0/maps-1.1.0.tar.gz",
> +    "sha256": "0517kakkk7lr7ays6rrnl276709kcm5yvkp8g6cwjnfih7pmnkn9",
> +    "url": "https://github.com/nextcloud/maps/releases/download/v1.1.0-2a-nightly/maps-1.1.0-2a-nightly.tar.gz",

nc4nix actually detects pre-releases, but apparently it doesn't cope well with whatever this gibberish is :shrug: 

will revert the relevant parts.
