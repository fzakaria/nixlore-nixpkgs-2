From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fallout-ce: init at 1.0.0
Date: Thu, 29 Jun 2023 13:59:06 +0000
Message-ID: <239450.rc1246663005@nixpkgs.nixlore.dev>
In-Reply-To: <239450.r1505363070@nixpkgs.nixlore.dev>
References: <239450@nixpkgs.nixlore.dev> <239450.r1505363070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239450#discussion_r1246663005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fallout-ce/default.nix b/pkgs/games/fallout-ce/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  fpattern = fetchFromGitHub {
> +    owner = "Loadmaster";
> +    repo = "fpattern";
> +    rev = "v1.9";
> +    hash = "sha256-/QvMQCmoocaXfDm3/c3IAPyfZqR6d7IiJ9UoFKZTpVI=";
> +  };
> +
> +  buildInputs = [ cmake SDL2 ];

cmake goes to nativeBuildInputs
