From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xash3d: init at unstable-2023-06-13
Date: Thu, 31 Aug 2023 12:17:29 +0000
Message-ID: <238392.rc1311541209@nixpkgs.nixlore.dev>
In-Reply-To: <238392.patch.6c490dca2333@nixpkgs.nixlore.dev>
References: <238392@nixpkgs.nixlore.dev> <238392.patch.6c490dca2333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238392#discussion_r1311541209
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xash3d/default.nix b/pkgs/games/xash3d/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  buildInputs = [
> +    SDL2
> +    libopus
> +    freetype
> +    fontconfig
> +  ];
> +
> +  wafConfigureFlags = [ "-P" "-T release" ]

Nitpick, could you use `--enable-packaging` and `--build-type=release` instead? It's easier to see at a glance what it's doing.
