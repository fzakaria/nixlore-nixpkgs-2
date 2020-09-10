From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] traefik: 2.2.8 -> 2.2.11, pin to go 1.14
Date: Thu, 10 Sep 2020 08:06:31 +0000
Message-ID: <97568.rc486145683@nixpkgs.nixlore.dev>
In-Reply-To: <97568.rc486087196@nixpkgs.nixlore.dev>
References: <97568@nixpkgs.nixlore.dev> <97568.rc486087196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97568#discussion_r486145683
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1511,7 +1511,7 @@ in
>  
>    caddy = callPackage ../servers/caddy { buildGoModule = buildGo114Module; };  # https://github.com/lucas-clemente/quic-go/issues/2614
>    caddy1 = callPackage ../servers/caddy/v1.nix { buildGoModule = buildGo114Module; };
> -  traefik = callPackage ../servers/traefik { };
> +  traefik = callPackage ../servers/traefik { buildGoModule = buildGo114Module; };

Good point, added!
