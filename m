From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] python3Packages.nix-prefetch-github: 6.0.1 -> 7.0.0
Date: Thu, 13 Jul 2023 20:05:34 +0000
Message-ID: <243018.rc1263005815@nixpkgs.nixlore.dev>
In-Reply-To: <243018.rc1262981930@nixpkgs.nixlore.dev>
References: <243018@nixpkgs.nixlore.dev> <243018.rc1262981930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243018#discussion_r1263005815
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/solana-validator/update.sh b/pkgs/applications/blockchains/solana-validator/update.sh
> @@ -1,9 +1,9 @@
>  #!/usr/bin/env nix-shell
> -#! nix-shell -i oil -p jq sd nix-prefetch-github ripgrep
> +#! nix-shell -i oil -p jq moreutils nix-prefetch-github sd

good idea, done!
