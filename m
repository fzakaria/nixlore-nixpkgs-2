From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osu-lazer: 2022.1101.0 -> 2022.1228.0
Date: Wed, 28 Dec 2022 19:54:12 +0000
Message-ID: <208019.rc1058558821@nixpkgs.nixlore.dev>
In-Reply-To: <208019.patch.3dba35804ec1@nixpkgs.nixlore.dev>
References: <208019@nixpkgs.nixlore.dev> <208019.patch.3dba35804ec1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208019#discussion_r1058558821
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/osu-lazer/default.nix b/pkgs/games/osu-lazer/default.nix
> @@ -10,22 +10,29 @@
> [...]
> +, xorg
> +, udev
>  }:
>  
>  buildDotnetModule rec {
>    pname = "osu-lazer";
> -  version = "2022.1101.0";
> +  version = "2022.1227.0";

There is the `2022.1228.0` bugfix release, so I think we can change to it.
