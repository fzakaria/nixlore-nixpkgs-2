From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] translatelocally: update, fix aarch64, add model pkgs
Date: Sat, 09 Dec 2023 21:20:32 +0000
Message-ID: <258261.rc1421572386@nixpkgs.nixlore.dev>
In-Reply-To: <258261.rc1421567456@nixpkgs.nixlore.dev>
References: <258261@nixpkgs.nixlore.dev> <258261.rc1421567456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258261#discussion_r1421572386
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/translatelocally-models/update.sh b/pkgs/misc/translatelocally-models/update.sh
> @@ -0,0 +1,8 @@
> +#!/usr/bin/env nix-shell
> +#! nix-shell -i bash -p curl -p jq
> +
> +set -eu -o pipefail
> +
> +curl https://translatelocally.com/models.json \
> +  | jq \

Done and amended :+1:
