From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: add updateScript
Date: Tue, 21 Sep 2021 19:09:16 +0000
Message-ID: <138817.rc713342270@nixpkgs.nixlore.dev>
In-Reply-To: <138817.patch.000ae6712876@nixpkgs.nixlore.dev>
References: <138817@nixpkgs.nixlore.dev> <138817.patch.000ae6712876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138817#discussion_r713342270
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/update.sh b/pkgs/applications/networking/cluster/k3s/update.sh
> @@ -0,0 +1,54 @@
> [...]
> +
> +set -eou pipefail
> +
> +SCRIPT_DIR=$(dirname "${BASH_SOURCE[0]}")
> +
> +cd $SCRIPT_DIR
> +
> +LATEST_TAG_RAWFILE=`mktemp`

```suggestion
LATEST_TAG_RAWFILE=$(mktemp)
```
