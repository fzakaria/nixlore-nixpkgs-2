From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2modman: init at 3.1.42
Date: Thu, 04 May 2023 02:30:47 +0000
Message-ID: <229551.rc1184482348@nixpkgs.nixlore.dev>
In-Reply-To: <229551.rc1184369497@nixpkgs.nixlore.dev>
References: <229551@nixpkgs.nixlore.dev> <229551.rc1184369497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229551#discussion_r1184482348
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/r2modman/default.nix b/pkgs/games/r2modman/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +      categories = [ "Game" ];
> +      keywords = [ "launcher" "mod manager" "thunderstore" ];
> +    })
> +  ];
> +
> +  passthru.updateScript = gitUpdater {
> +    rev-prefix = "v";
> +  };

I think this should work now with the derivation rewrite.
