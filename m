From: "fee1-dead" <fee1-dead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: add update script
Date: Tue, 08 Aug 2023 05:16:16 +0000
Message-ID: <245211.rc1286604246@nixpkgs.nixlore.dev>
In-Reply-To: <245211.rc1286597187@nixpkgs.nixlore.dev>
References: <245211@nixpkgs.nixlore.dev> <245211.rc1286597187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245211#discussion_r1286604246
X-GitHub-Login: fee1-dead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/qq/update.sh b/pkgs/applications/networking/instant-messengers/qq/update.sh
> @@ -0,0 +1,44 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl nix-prefetch-git jq
> +
> +set -euo pipefail
> +

done, thanks!
