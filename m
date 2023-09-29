From: "offsetcyan" <offsetcyan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile-goblins: init at 0.11.0
Date: Fri, 29 Sep 2023 22:18:22 +0000
Message-ID: <258104.rc1341831467@nixpkgs.nixlore.dev>
In-Reply-To: <258104.rc1341830508@nixpkgs.nixlore.dev>
References: <258104@nixpkgs.nixlore.dev> <258104.rc1341830508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258104#discussion_r1341831467
X-GitHub-Login: offsetcyan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guile-goblins/package.nix b/pkgs/by-name/gu/guile-goblins/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  src = fetchurl {
> +    url =
> +      "https://spritely.institute/files/releases/guile-goblins/guile-goblins-${version}.tar.gz";
> +    hash = "sha256-1FD35xvayqC04oPdgts08DJl6PVnhc9K/Dr+NYtxhMU=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config texinfo ];

So if the build fails with `strictDeps = true`, put `guile` into `nativeBuildInputs` - should I keep `strictDeps = true` after that?
