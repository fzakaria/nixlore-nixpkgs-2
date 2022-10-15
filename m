From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uptime-kuma: init package and module
Date: Sat, 15 Oct 2022 21:54:01 +0000
Message-ID: <189807.rc996358611@nixpkgs.nixlore.dev>
In-Reply-To: <189807.rc985512011@nixpkgs.nixlore.dev>
References: <189807@nixpkgs.nixlore.dev> <189807.rc985512011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189807#discussion_r996358611
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/uptime-kuma/default.nix b/pkgs/servers/monitoring/uptime-kuma/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    };
> +
> +    updateScript = ./update.sh;
> +
> +    ui = fetchzip {
> +      name = "uptime-kuma-dist-${finalAttrs.version}";
> +      url = "https://github.com/louislam/uptime-kuma/releases/download/${finalAttrs.version}/dist.tar.gz";
> +      sha256 = "sha256-2fO3OcabCDjGj7Gnniqf3Mw4t90/05P2ofmweHu0oXY=";

I think it is interesting ! I've added that
