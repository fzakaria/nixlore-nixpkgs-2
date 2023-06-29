From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fallout-ce: init at 1.0.0
Date: Thu, 29 Jun 2023 13:58:58 +0000
Message-ID: <239450.rc1246662816@nixpkgs.nixlore.dev>
In-Reply-To: <239450.r1505363070@nixpkgs.nixlore.dev>
References: <239450@nixpkgs.nixlore.dev> <239450.r1505363070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239450#discussion_r1246662816
X-GitHub-Login: SuperSandro2000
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

same as fallout2-ce, we can share this between the packages
