From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fallout-ce: init at 1.0.0
Date: Thu, 29 Jun 2023 15:40:11 +0000
Message-ID: <239450.rc1246814734@nixpkgs.nixlore.dev>
In-Reply-To: <239450.rc1246662816@nixpkgs.nixlore.dev>
References: <239450@nixpkgs.nixlore.dev> <239450.rc1246662816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239450#discussion_r1246814734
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

What would be a good way of doing that? It's a source release so doesn't have a binary to speak of, which I would think means it's a poor fit to be a `nixpkg` unless I'm mistaken.

Also note it's a very small artifact so size concerns are minimal.
