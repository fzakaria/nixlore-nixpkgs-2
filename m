From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pysmartapp, python3Packages.pysmartthings, python3Packages.smhi, python3Packages.homeconnect
Date: Sat, 24 Apr 2021 10:34:51 +0000
Message-ID: <119628.rc619641652@nixpkgs.nixlore.dev>
In-Reply-To: <119628.patch.c437a1d64850@nixpkgs.nixlore.dev>
References: <119628@nixpkgs.nixlore.dev> <119628.patch.c437a1d64850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119628#discussion_r619641652
X-GitHub-Login: SuperSandro2000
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

Can we enable tests for any of them?
