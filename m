From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eternity-engine: 3.43.02 -> 4.02.00
Date: Wed, 14 Jul 2021 00:51:32 +0000
Message-ID: <129832.rc669203352@nixpkgs.nixlore.dev>
In-Reply-To: <129832.patch.0c8ba484a8a0@nixpkgs.nixlore.dev>
References: <129832@nixpkgs.nixlore.dev> <129832.patch.0c8ba484a8a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129832#discussion_r669203352
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/eternity-engine/default.nix b/pkgs/games/eternity-engine/default.nix
> @@ -1,20 +1,21 @@
> [...]
> +  buildInputs = [ libGL SDL2 SDL2_mixer SDL2_net ];
>  
>    installPhase = ''
> -    install -Dm755 source/eternity $out/lib/eternity/eternity
> +    install -Dm755 eternity/eternity $out/lib/eternity/eternity
>      cp -r $src/base $out/lib/eternity/base
>      mkdir $out/bin
>      makeWrapper $out/lib/eternity/eternity $out/bin/eternity

Please update the homepage to https://doomworld.com/eternity/
