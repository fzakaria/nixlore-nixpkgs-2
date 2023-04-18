From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] memos: init at 0.12.2
Date: Tue, 18 Apr 2023 07:07:00 +0000
Message-ID: <224355.rc1169588176@nixpkgs.nixlore.dev>
In-Reply-To: <224355.patch.3b19da79beb5@nixpkgs.nixlore.dev>
References: <224355@nixpkgs.nixlore.dev> <224355.patch.3b19da79beb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224355#discussion_r1169588176
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/memos/update.sh b/pkgs/servers/memos/update.sh
> @@ -0,0 +1,55 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -I nixpkgs=../../../ -i bash -p nix wget nix-prefetch-github moreutils jq prefetch-npm-deps nodejs
> +
> +set -euo pipefail
> +
> +CURRENT_VERSION=$(nix eval -f ../../../ --raw memos.version)

if running with the update infra, this is passed.

https://nixos.org/manual/nixpkgs/unstable/#special-variables
