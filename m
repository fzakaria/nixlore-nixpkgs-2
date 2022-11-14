From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heroic: Add optional Wine dependencies
Date: Mon, 14 Nov 2022 20:21:23 +0000
Message-ID: <200076.rc1022027993@nixpkgs.nixlore.dev>
In-Reply-To: <200076.rc1021336585@nixpkgs.nixlore.dev>
References: <200076@nixpkgs.nixlore.dev> <200076.rc1021336585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200076#discussion_r1022027993
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/heroic/fhsenv.nix b/pkgs/games/heroic/fhsenv.nix
> @@ -12,6 +12,7 @@ buildFHSUserEnv {
>  
>    targetPkgs = pkgs: with pkgs; [
>      heroic-unwrapped
> +    gamemode

It seems like it should, but without this, trying to launch games from Heroic with the GameMode option enabled fails with a `dlopen()` error.
