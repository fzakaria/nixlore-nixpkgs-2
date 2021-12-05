From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tuxedo Control Center
Date: Sun, 05 Dec 2021 05:37:37 +0000
Message-ID: <135841.rc762513499@nixpkgs.nixlore.dev>
In-Reply-To: <135841.patch.67b6d9ba7a25@nixpkgs.nixlore.dev>
References: <135841@nixpkgs.nixlore.dev> <135841.patch.67b6d9ba7a25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135841#discussion_r762513499
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuxedo-control-center/update.sh b/pkgs/os-specific/linux/tuxedo-control-center/update.sh
> @@ -0,0 +1,37 @@
> +#!/usr/bin/env bash
> +
> +set -eu -o pipefail
> +
> +SCRIPTDIR="$( dirname "${BASH_SOURCE[0]}" )"
> +NIXPKGS="$SCRIPTDIR"/../../../..
> +node2nix="$(nix-build "$NIXPKGS" -A nodePackages.node2nix)/bin/node2nix"
> +curl="$(nix-build "$NIXPKGS" -A curl)/bin/curl"

```suggestion
```
