From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] natural-pong: init at 0.1.0
Date: Sun, 18 Jun 2023 14:23:38 +0000
Message-ID: <234019.rc1233315010@nixpkgs.nixlore.dev>
In-Reply-To: <234019.patch.3cd00618e6bb@nixpkgs.nixlore.dev>
References: <234019@nixpkgs.nixlore.dev> <234019.patch.3cd00618e6bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234019#discussion_r1233315010
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/natural-pong/default.nix b/pkgs/games/natural-pong/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "M0rious";
> +    repo = "3d-pong";
> +    rev = "3cbe82e080bf894622364a88322fc19b7b5fc447";
> +    hash = "sha256-0gQO5PX9vVcsGf3z2ikWtCNtuC1b855bLXMsvJRU23o=";
> +  };
> +  postInstall = ''
> +    mv $out/bin/pong $out/bin/natural-pong

that dons't look quite right but to be honest I don't know anything better.
