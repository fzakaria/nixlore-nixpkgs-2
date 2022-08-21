From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ripe-atlas-tools: init at 2.3.0
Date: Sun, 21 Aug 2022 03:20:08 +0000
Message-ID: <155273.rc950780303@nixpkgs.nixlore.dev>
In-Reply-To: <155273.patch.4d85e596e7b7@nixpkgs.nixlore.dev>
References: <155273@nixpkgs.nixlore.dev> <155273.patch.4d85e596e7b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155273#discussion_r950780303
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ripe-atlas-tools/update.sh b/pkgs/tools/networking/ripe-atlas-tools/update.sh
> @@ -0,0 +1,5 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p nix-update
> +set -eu -o pipefail
> +
> +nix-update ripe-atlas-tools

```suggestion
```
we don't need this
