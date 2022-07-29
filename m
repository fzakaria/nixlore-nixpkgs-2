From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tradingview: init at 1.0.10
Date: Fri, 29 Jul 2022 14:40:16 +0000
Message-ID: <179081.rc933342386@nixpkgs.nixlore.dev>
In-Reply-To: <179081.patch.1a5e3c0bd682@nixpkgs.nixlore.dev>
References: <179081@nixpkgs.nixlore.dev> <179081.patch.1a5e3c0bd682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179081#discussion_r933342386
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/tradingview/update.sh b/pkgs/applications/office/tradingview/update.sh
> @@ -0,0 +1,47 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl gnused gnugrep jq
> +
> +set -eu -o pipefail
> +
> +dirname=$(dirname "$0" | xargs realpath)

```suggestion
dirname="$(realpath "$(dirname "$0")")"
```
