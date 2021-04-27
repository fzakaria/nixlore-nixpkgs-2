From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stm32cubemx: 6.0.1 -> 6.2.1
Date: Tue, 27 Apr 2021 12:45:03 +0000
Message-ID: <120341.rc621172346@nixpkgs.nixlore.dev>
In-Reply-To: <120341.patch.be1392dbd9de@nixpkgs.nixlore.dev>
References: <120341@nixpkgs.nixlore.dev> <120341.patch.be1392dbd9de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120341#discussion_r621172346
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/stm32cubemx/default.nix b/pkgs/development/tools/misc/stm32cubemx/default.nix
> @@ -1,47 +1,52 @@
> [...]
> +  version = "6.2.1";
>    desktopItem = makeDesktopItem {
>      name = "stm32CubeMX";
>      exec = "stm32cubemx";
>      desktopName = "STM32CubeMX";
>      categories = "Development;";
>      icon = "stm32cubemx";
>    };

This can be moved into a copyDesktopItems
