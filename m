From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openarena: cleanup
Date: Fri, 18 Aug 2023 10:35:27 +0000
Message-ID: <249902.rc1298298925@nixpkgs.nixlore.dev>
In-Reply-To: <249902.patch.b3e88d6573fe@nixpkgs.nixlore.dev>
References: <249902@nixpkgs.nixlore.dev> <249902.patch.b3e88d6573fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249902#discussion_r1298298925
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openarena/default.nix b/pkgs/games/openarena/default.nix
> @@ -1,43 +1,95 @@
> [...]
> 
>    meta = {
> -    description = "Crossplatform openarena client";
> +    description = "A fast-paced 3D first-person shooter, similar to id Software Inc.'s Quake III Arena";
>      homepage = "http://openarena.ws/";
> -    maintainers = [ lib.maintainers.wyvie ];
> -    platforms = [ "i386-linux" "x86_64-linux" ];
>      license = lib.licenses.gpl2;

Can you update the license to `gpl2Plus` while you are at it?
https://github.com/OpenArena/engine/blob/master/ui/menudef.h#L9-L10
