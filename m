From: "WhiteBlackGoose" <WhiteBlackGoose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] litemdview: init at 0.0.32
Date: Tue, 10 Jan 2023 10:40:15 +0000
Message-ID: <209770.rc1065613423@nixpkgs.nixlore.dev>
In-Reply-To: <209770.rc1064304807@nixpkgs.nixlore.dev>
References: <209770@nixpkgs.nixlore.dev> <209770.rc1064304807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209770#discussion_r1065613423
X-GitHub-Login: WhiteBlackGoose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/litemdview/default.nix b/pkgs/applications/graphics/litemdview/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    autoconf
> +    automake
> +    pkg-config
> +    libtool
> +    cairo

Strange, it didn't build for me without cairo
Maybe it wasn't cairo that was the problem, will try without it
