From: "sebastianblunt" <sebastianblunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyberchef: init at 9.37.3
Date: Sat, 14 May 2022 19:13:01 +0000
Message-ID: <168222.rc873064894@nixpkgs.nixlore.dev>
In-Reply-To: <168222.rc872952385@nixpkgs.nixlore.dev>
References: <168222@nixpkgs.nixlore.dev> <168222.rc872952385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168222#discussion_r873064894
X-GitHub-Login: sebastianblunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cyberchef/generate.sh b/pkgs/tools/misc/cyberchef/generate.sh
> @@ -0,0 +1,21 @@
> +#!/usr/bin/env nix-shell
> +#! nix-shell -i bash -p nodePackages.node2nix jq gnutar gzip curl moreutils
> +set -euo pipefail
> +
> +VERSION=9.37.3
> +

Yes, unfortunately.
