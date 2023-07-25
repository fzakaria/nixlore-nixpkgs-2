From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunar-client: adapt and update to 3.0.7
Date: Tue, 25 Jul 2023 07:48:54 +0000
Message-ID: <243779.rc1273139356@nixpkgs.nixlore.dev>
In-Reply-To: <243779.rc1272738952@nixpkgs.nixlore.dev>
References: <243779@nixpkgs.nixlore.dev> <243779.rc1272738952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243779#discussion_r1273139356
X-GitHub-Login: surfaceflinger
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

Should be better now :)
