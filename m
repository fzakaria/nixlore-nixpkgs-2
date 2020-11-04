From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] iosevka: 3.2.2 -> 3.7.1
Date: Wed, 04 Nov 2020 15:33:08 +0000
Message-ID: <99004.rc517430801@nixpkgs.nixlore.dev>
In-Reply-To: <99004.patch.26ce7f260775@nixpkgs.nixlore.dev>
References: <99004@nixpkgs.nixlore.dev> <99004.patch.26ce7f260775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99004#discussion_r517430801
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/update-default.sh b/pkgs/data/fonts/iosevka/update-default.sh
> @@ -0,0 +1,21 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p common-updater-scripts coreutils gawk replace
> +set -euo pipefail
> +cd "$(dirname "${BASH_SOURCE[0]}")"
> +
> +nixpkgs=../../../..

Same here.
