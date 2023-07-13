From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] python3Packages.nix-prefetch-github: 6.0.1 -> 7.0.0
Date: Thu, 13 Jul 2023 19:36:19 +0000
Message-ID: <243018.rc1262981930@nixpkgs.nixlore.dev>
In-Reply-To: <243018.patch.c06efc2173df@nixpkgs.nixlore.dev>
References: <243018@nixpkgs.nixlore.dev> <243018.patch.c06efc2173df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243018#discussion_r1262981930
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/solana-validator/update.sh b/pkgs/applications/blockchains/solana-validator/update.sh
> @@ -1,9 +1,9 @@
>  #!/usr/bin/env nix-shell
> -#! nix-shell -i oil -p jq sd nix-prefetch-github ripgrep
> +#! nix-shell -i oil -p jq moreutils nix-prefetch-github sd

we should use gnused instead
