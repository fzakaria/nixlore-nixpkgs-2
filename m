From: "kira64xyz" <kira64xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citra: rename to citra-nightly, init citra-canary
Date: Thu, 19 May 2022 20:04:55 +0000
Message-ID: <173433.rc877487271@nixpkgs.nixlore.dev>
In-Reply-To: <173433.rc877475275@nixpkgs.nixlore.dev>
References: <173433@nixpkgs.nixlore.dev> <173433.rc877475275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173433#discussion_r877487271
X-GitHub-Login: kira64xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/citra/update.sh b/pkgs/applications/emulators/citra/update.sh
> @@ -0,0 +1,84 @@
> +#! /usr/bin/env nix-shell
> +#! nix-shell -i bash -p nix nix-prefetch-git coreutils curl jq gnused
> +
> +set -e

Added, thanks :blush:
