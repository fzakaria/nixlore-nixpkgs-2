From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamPackages.steam-fhsenv: fix Proton
Date: Sat, 10 Jul 2021 00:52:13 +0000
Message-ID: <129805.rc667266915@nixpkgs.nixlore.dev>
In-Reply-To: <129805.patch.b4d3ea24bedd@nixpkgs.nixlore.dev>
References: <129805@nixpkgs.nixlore.dev> <129805.patch.b4d3ea24bedd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129805#discussion_r667266915
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -157,7 +157,7 @@ in buildFHSUserEnv rec {
>      xorg.libXdamage
>      xorg.libxshmfence
>      xorg.libXxf86vm
> -    llvm_11.lib
> +    llvmPackages_latest.llvm.lib

If

> LLVM must match version required by Mesa

is the justification, please add it here as a comment, so that we know in the future.
