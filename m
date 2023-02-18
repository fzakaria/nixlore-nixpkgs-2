From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam-small: init
Date: Sat, 18 Feb 2023 16:17:27 +0000
Message-ID: <216972.rc1111055875@nixpkgs.nixlore.dev>
In-Reply-To: <216972.patch.a62d44469793@nixpkgs.nixlore.dev>
References: <216972@nixpkgs.nixlore.dev> <216972.patch.a62d44469793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216972#discussion_r1111055875
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -212,8 +158,48 @@ in buildFHSUserEnv rec {
> [...]
> +    libvorbis # Dead Cells
> +    libxcrypt # Alien Isolation, XCOM 2, Company of Heroes 2
> +    mono
> +    xorg.xkeyboardconfig
> +    xorg.libpciaccess
> +    xorg.libXScrnSaver # Dead Cells
> +    udev # shadow of the tomb raider
> +    icu # dotnet runtime, e.g. stardew valley

Stardew Valley
