From: "ciferkey" <ciferkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xivlauncher: 1.0.4 -> 1.0.6
Date: Wed, 04 Oct 2023 18:50:12 +0000
Message-ID: <258794.rc1346318426@nixpkgs.nixlore.dev>
In-Reply-To: <258794.rc1346305981@nixpkgs.nixlore.dev>
References: <258794@nixpkgs.nixlore.dev> <258794.rc1346305981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258794#discussion_r1346318426
X-GitHub-Login: ciferkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xivlauncher/default.nix b/pkgs/games/xivlauncher/default.nix
> @@ -3,7 +3,7 @@
>  , useSteamRun ? true }:
>  
>  let
> -  rev = "1.0.4";
> +  rev = "1.0.5";

I'm not at my desktop right now but does deps.nix also need an update to build or is it using the same versions?
