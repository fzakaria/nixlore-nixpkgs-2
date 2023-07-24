From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunar-client: adapt and update to 3.0.7
Date: Mon, 24 Jul 2023 20:47:05 +0000
Message-ID: <243779.rc1272738952@nixpkgs.nixlore.dev>
In-Reply-To: <243779.patch.75ce7214f11b@nixpkgs.nixlore.dev>
References: <243779@nixpkgs.nixlore.dev> <243779.patch.75ce7214f11b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243779#discussion_r1272738952
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/lunar-client/default.nix b/pkgs/games/lunar-client/default.nix
> @@ -2,12 +2,12 @@
> [...]
> -  version = "2.15.1";
> +  version = "2.16.1";
>  
>    desktopItem = makeDesktopItem {
>      name = "lunar-client";
>      exec = "lunar-client";
> -    icon = "lunarclient";
> +    icon = "launcher";

Isn't that name super generic and could easily clash?
