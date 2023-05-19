From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pgadmin4: 7.0 -> 7.1
Date: Fri, 19 May 2023 18:14:31 +0000
Message-ID: <232012.rc1199245246@nixpkgs.nixlore.dev>
In-Reply-To: <232012.rc1199213972@nixpkgs.nixlore.dev>
References: <232012@nixpkgs.nixlore.dev> <232012.rc1199213972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232012#discussion_r1199245246
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/update.sh b/pkgs/tools/admin/pgadmin/update.sh
> @@ -0,0 +1,130 @@
> [...]
> +#!nix-shell -i bash -p curl wget jq yq common-updater-scripts prefetch-yarn-deps yarn-lock-converter
> +
> +set -eu -o pipefail
> +
> +RED='\033[0;31m'
> +GREEN='\033[0;32m'
> +YELLOW='\033[1;33m'
> +NC='\033[0m' # No Color

1) It looks better
2)  there is a lot of output from the yarn-lock-converter, so it makes debugging any issues easier to spot

Does it hurt keeping the colors in?
