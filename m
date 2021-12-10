From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] papermc: 1.17.1r97 -> 1.17.1r399
Date: Fri, 10 Dec 2021 08:42:45 +0000
Message-ID: <149989.rc766478375@nixpkgs.nixlore.dev>
In-Reply-To: <149989.rc766345044@nixpkgs.nixlore.dev>
References: <149989@nixpkgs.nixlore.dev> <149989.rc766345044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149989#discussion_r766478375
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/papermc/default.nix b/pkgs/games/papermc/default.nix
> @@ -1,10 +1,10 @@
>  { lib, stdenv, fetchurl, bash, jre }:
>  let
>    mcVersion = "1.17.1";
> -  buildNum = "97";
> +  buildNum = "399";
>    jar = fetchurl {
>      url = "https://papermc.io/api/v1/paper/${mcVersion}/${buildNum}/download";

Huhh, I'm surprised that they serve a broken jar instead of blocking the download directly. Thank you for catching this!!
