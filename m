From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minosoft: init at 7ba4569
Date: Fri, 04 Aug 2023 19:36:02 +0000
Message-ID: <244566.rc1284784742@nixpkgs.nixlore.dev>
In-Reply-To: <244566.patch.e6147e1d7bb0@nixpkgs.nixlore.dev>
References: <244566@nixpkgs.nixlore.dev> <244566.patch.e6147e1d7bb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244566#discussion_r1284784742
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minosoft/default.nix b/pkgs/games/minosoft/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +      fromSource
> +      binaryBytecode  # deps
> +    ];
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ aprl ];
> +    platforms = platforms.all;
> +    # https://github.com/NixOS/nixpkgs/pull/99885#issuecomment-740065005
> +    #broken = stdenv.isDarwin;

??
