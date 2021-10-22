From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: 2.27.1 -> 2.30.3
Date: Fri, 22 Oct 2021 11:11:55 +0000
Message-ID: <141477.rc734448165@nixpkgs.nixlore.dev>
In-Reply-To: <141477.patch.c319107a930f@nixpkgs.nixlore.dev>
References: <141477@nixpkgs.nixlore.dev> <141477.patch.c319107a930f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141477#discussion_r734448165
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/webui/update-web-deps.sh b/pkgs/servers/monitoring/prometheus/webui/update-web-deps.sh
> @@ -0,0 +1,33 @@
> +#!/usr/bin/env nix-shell
> +#! nix-shell -i bash -p nodePackages.node2nix
> +set -euo pipefail
> +
> +if [ "$#" -ne 1 ] || [[ "$1" == -* ]]; then
> +        echo "Regenerates the npm dependency lock files for the prometheus package."
> +        echo "Usage: $0 <git release tag>"
> +        exit 1

```suggestion
    echo "Regenerates the npm dependency lock files for the prometheus package."
    echo "Usage: $0 <git release tag>"
    exit 1
```
