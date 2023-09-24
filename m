From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: add update script
Date: Sun, 24 Sep 2023 15:25:58 +0000
Message-ID: <245211.rc1335203784@nixpkgs.nixlore.dev>
In-Reply-To: <245211.rc1335202978@nixpkgs.nixlore.dev>
References: <245211@nixpkgs.nixlore.dev> <245211.rc1335202978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245211#discussion_r1335203784
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/qq/update.sh b/pkgs/applications/networking/instant-messengers/qq/update.sh
> @@ -0,0 +1,46 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl nix-prefetch-git jq

I'm not sure if `--pure` will shadow `UPDATE_NIX_ATTR_PATH`, but git and nix are at least needed.
