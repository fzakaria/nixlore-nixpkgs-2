From: "RealTirex" <RealTirex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xdp-tools: init at 1.2.5
Date: Wed, 10 Aug 2022 09:33:44 +0000
Message-ID: <185559.rc942237473@nixpkgs.nixlore.dev>
In-Reply-To: <185559.rc942013091@nixpkgs.nixlore.dev>
References: <185559@nixpkgs.nixlore.dev> <185559.rc942013091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185559#discussion_r942237473
X-GitHub-Login: RealTirex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/xdp-tools/default.nix b/pkgs/tools/networking/xdp-tools/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  configurePhase = ''
> +    ./configure
> +  '';
> +
> +  buildPhase = ''
> +    make V=1
> +  '';

You're right, also `configurePhase` is not necessary
