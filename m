From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heroic: Add optional Wine dependencies
Date: Mon, 14 Nov 2022 20:23:32 +0000
Message-ID: <200076.rc1022030412@nixpkgs.nixlore.dev>
In-Reply-To: <200076.rc1021336585@nixpkgs.nixlore.dev>
References: <200076@nixpkgs.nixlore.dev> <200076.rc1021336585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200076#discussion_r1022030412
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

Ok, I was wondering this because I was working on the updating Bottles, which didn't require it (though Bottles itself isn't in an FHS environment, so that's probably the difference).
