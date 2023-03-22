From: "clerie" <clerie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsnake: init at 3.0.1
Date: Wed, 22 Mar 2023 13:54:16 +0000
Message-ID: <206906.rc1144852790@nixpkgs.nixlore.dev>
In-Reply-To: <206906.rc1140431306@nixpkgs.nixlore.dev>
References: <206906@nixpkgs.nixlore.dev> <206906.rc1140431306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206906#discussion_r1144852790
X-GitHub-Login: clerie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/nsnake/default.nix b/pkgs/games/nsnake/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "alexdantas";
> +    repo = "nSnake";
> +    rev = "v${version}";
> +    sha256 = "sha256-MixwIhyymruruV8G8PjmR9EoZBpaDVBCKBccSFL0lS8=";
> +  };
> +
> +  propagatedBuildInputs = [ ncurses ];

Right, this way it works too. Just did too much Python ^^
