From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heroic: Add optional Wine dependencies
Date: Mon, 14 Nov 2022 10:40:03 +0000
Message-ID: <200076.rc1021336585@nixpkgs.nixlore.dev>
In-Reply-To: <200076.patch.2528455a41c6@nixpkgs.nixlore.dev>
References: <200076@nixpkgs.nixlore.dev> <200076.patch.2528455a41c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200076#discussion_r1021336585
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/heroic/fhsenv.nix b/pkgs/games/heroic/fhsenv.nix
> @@ -12,6 +12,7 @@ buildFHSUserEnv {
>  
>    targetPkgs = pkgs: with pkgs; [
>      heroic-unwrapped
> +    gamemode

With `programs.gamemode.enable = true;`, isn't `gamemode` visible in the FHS even without it being in `targetPkgs`?
