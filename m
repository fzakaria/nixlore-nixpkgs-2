From: "canndrew" <canndrew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eternity-engine: 3.43.02 -> 4.02.00
Date: Mon, 30 Aug 2021 04:23:41 +0000
Message-ID: <129832.rc698157285@nixpkgs.nixlore.dev>
In-Reply-To: <129832.rc669203352@nixpkgs.nixlore.dev>
References: <129832@nixpkgs.nixlore.dev> <129832.rc669203352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129832#discussion_r698157285
X-GitHub-Login: canndrew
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

Done.
