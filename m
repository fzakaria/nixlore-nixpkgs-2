From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fallout-ce: init at 1.0.0
Date: Fri, 30 Jun 2023 21:09:49 +0000
Message-ID: <239450.rc1248287354@nixpkgs.nixlore.dev>
In-Reply-To: <239450.rc1246662816@nixpkgs.nixlore.dev>
References: <239450@nixpkgs.nixlore.dev> <239450.rc1246662816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239450#discussion_r1248287354
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fallout-ce/default.nix b/pkgs/games/fallout-ce/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "alexbatalov";
> +    repo = "fallout1-ce";
> +    rev = "v${finalAttr.version}";
> +    hash = "sha256-EvRkOlvtiVao63S0WRKKuHlhfkdTgc0m6GTyv4EfJFU=";
> +  };
> +
> +  fpattern = fetchFromGitHub {

packaged
