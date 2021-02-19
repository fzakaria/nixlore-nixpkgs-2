From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] powerdns-admin: init at 0.2.3
Date: Fri, 19 Feb 2021 08:47:59 +0000
Message-ID: <109841.rc579019253@nixpkgs.nixlore.dev>
In-Reply-To: <109841.patch.0aa2fcb9ff49@nixpkgs.nixlore.dev>
References: <109841@nixpkgs.nixlore.dev> <109841.patch.0aa2fcb9ff49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109841#discussion_r579019253
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/powerdns-admin/update-asset-deps.sh b/pkgs/applications/networking/powerdns-admin/update-asset-deps.sh
> @@ -0,0 +1,20 @@
> [...]
> +#!nix-shell -I nixpkgs=../../../.. -i bash -p wget yarn2nix-moretea.yarn2nix jq
> +
> +# This script is based upon:
> +# pkgs/applications/networking/instant-messengers/riot/update-riot-desktop.sh
> +
> +set -euo pipefail
> +
> +if [ "$#" -ne 1 ] || [[ "$1" == -* ]]; then

```suggestion
if [[ $# -ne 1 || $1 == -* ]]; then
```
