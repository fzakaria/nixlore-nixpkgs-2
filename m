From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karma: init at 0.108
Date: Fri, 30 Sep 2022 11:39:49 +0000
Message-ID: <191922.rc984501588@nixpkgs.nixlore.dev>
In-Reply-To: <191922.patch.2349e39ee489@nixpkgs.nixlore.dev>
References: <191922@nixpkgs.nixlore.dev> <191922.patch.2349e39ee489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191922#discussion_r984501588
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/karma/generate-dependencies.sh b/pkgs/servers/monitoring/karma/generate-dependencies.sh
> @@ -0,0 +1,27 @@
> +#! /usr/bin/env nix-shell
> +#! nix-shell -i bash -p nodePackages.node2nix nodejs-18_x gnused wget
> +
> +# Usage: ./generate-dependencies.sh <version>
> +# Use the same version format as in ./default.nix (without the 'v')
> +
> +set -e

```suggestion
set -eou pipefail
```
