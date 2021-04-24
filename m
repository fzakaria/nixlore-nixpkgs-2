From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pysmartapp, python3Packages.pysmartthings, python3Packages.smhi, python3Packages.homeconnect
Date: Sat, 24 Apr 2021 12:27:47 +0000
Message-ID: <119628.rc619653125@nixpkgs.nixlore.dev>
In-Reply-To: <119628.rc619641652@nixpkgs.nixlore.dev>
References: <119628@nixpkgs.nixlore.dev> <119628.rc619641652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119628#discussion_r619653125
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -351,7 +351,7 @@
>      "hitron_coda" = ps: with ps; [ ];
>      "hive" = ps: with ps; [ ]; # missing inputs: pyhiveapi
>      "hlk_sw16" = ps: with ps; [ ]; # missing inputs: hlk-sw16
> -    "home_connect" = ps: with ps; [ aiohttp-cors ]; # missing inputs: homeconnect
> +    "home_connect" = ps: with ps; [ aiohttp-cors homeconnect ];

The `home_connect` has tests. It's worth a try, especially as they are already present for a while.
