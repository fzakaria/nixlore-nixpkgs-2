From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: add updateScript
Date: Wed, 22 Sep 2021 03:11:48 +0000
Message-ID: <138817.rc713558648@nixpkgs.nixlore.dev>
In-Reply-To: <138817.rc713540039@nixpkgs.nixlore.dev>
References: <138817@nixpkgs.nixlore.dev> <138817.rc713540039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138817#discussion_r713558648
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/update.sh b/pkgs/applications/networking/cluster/k3s/update.sh
> @@ -0,0 +1,59 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl gnugrep gnused jq
> +
> +set -eou pipefail
> +
> +cd $(dirname "${BASH_SOURCE[0]}")
> +
> +LATEST_TAG_RAWFILE=$(mktemp)

Done
