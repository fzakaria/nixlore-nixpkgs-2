From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pgadmin4: 7.0 -> 7.1
Date: Mon, 22 May 2023 19:36:13 +0000
Message-ID: <232012.rc1200963292@nixpkgs.nixlore.dev>
In-Reply-To: <232012.rc1199213972@nixpkgs.nixlore.dev>
References: <232012@nixpkgs.nixlore.dev> <232012.rc1199213972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232012#discussion_r1200963292
X-GitHub-Login: SuperSandro2000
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

Not sure how well the logs of e.g. r-ryantm look. Maybe they contain the plain escape characters.

Can we mute some of that output? Maybe redirect stdout to /dev/null?
