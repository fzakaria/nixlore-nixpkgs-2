From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-pmos-mobile: init at -pmos-2.2.0
Date: Wed, 11 Aug 2021 19:20:45 +0000
Message-ID: <121356.rc687108845@nixpkgs.nixlore.dev>
In-Reply-To: <121356.patch.e7694bd1f06c@nixpkgs.nixlore.dev>
References: <121356@nixpkgs.nixlore.dev> <121356.patch.e7694bd1f06c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121356#discussion_r687108845
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox-pmos-mobile/generate.sh b/pkgs/applications/networking/browsers/firefox-pmos-mobile/generate.sh
> @@ -0,0 +1,17 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -I nixpkgs=../../../../../ -i bash -p curl
> +
> +set -euo pipefail
> +
> +if [ "$#" -ne 1 ] || [[ "$1" == -* ]]; then

```suggestion
if [[ "$#" -ne 1 || "$1" == -* ]]; then
```
