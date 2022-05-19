From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citra: rename to citra-nightly, init citra-canary
Date: Thu, 19 May 2022 19:48:34 +0000
Message-ID: <173433.rc877475275@nixpkgs.nixlore.dev>
In-Reply-To: <173433.patch.4dd8c9218ef9@nixpkgs.nixlore.dev>
References: <173433@nixpkgs.nixlore.dev> <173433.patch.4dd8c9218ef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173433#discussion_r877475275
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/citra/update.sh b/pkgs/applications/emulators/citra/update.sh
> @@ -0,0 +1,84 @@
> +#! /usr/bin/env nix-shell
> +#! nix-shell -i bash -p nix nix-prefetch-git coreutils curl jq gnused
> +
> +set -e

Can we `set -euo pipefail`?
