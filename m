From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] build jellyfin from source, jellyfin: 10.7.2 -> 10.7.5
Date: Fri, 30 Apr 2021 01:39:24 +0000
Message-ID: <120344.rc623529322@nixpkgs.nixlore.dev>
In-Reply-To: <120344.patch.85cdacf67b8d@nixpkgs.nixlore.dev>
References: <120344@nixpkgs.nixlore.dev> <120344.patch.85cdacf67b8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120344#discussion_r623529322
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jellyfin/update.sh b/pkgs/servers/jellyfin/update.sh
> @@ -0,0 +1,52 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl jq common-updater-scripts dotnetCorePackages.sdk_5_0 gnused nix coreutils findutils
> +
> +set -u -e -o pipefail

```suggestion
set -euo pipefail
```
