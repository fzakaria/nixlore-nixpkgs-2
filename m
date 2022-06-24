From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] woodpecker-{agent,cli,server}: init at 0.15.3
Date: Fri, 24 Jun 2022 10:10:39 +0000
Message-ID: <178441.rc905923524@nixpkgs.nixlore.dev>
In-Reply-To: <178441.patch.b03ea1d21bca@nixpkgs.nixlore.dev>
References: <178441@nixpkgs.nixlore.dev> <178441.patch.b03ea1d21bca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178441#discussion_r905923524
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/woodpecker/update.sh b/pkgs/development/tools/continuous-integration/woodpecker/update.sh
> @@ -0,0 +1,44 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p nix wget prefetch-yarn-deps nix-prefetch-github jq
> +
> +if [ "$#" -gt 1 ] || [[ "$1" == -* ]]; then

```suggestion
if [[ $# -gt 1 || $1 == -* ]]; then
```
