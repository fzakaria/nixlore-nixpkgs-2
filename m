From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Qt 5.15.3
Date: Sun, 31 Oct 2021 12:43:22 +0000
Message-ID: <143852.rc739805489@nixpkgs.nixlore.dev>
In-Reply-To: <143852.patch.de97acd19010@nixpkgs.nixlore.dev>
References: <143852@nixpkgs.nixlore.dev> <143852.patch.de97acd19010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143852#discussion_r739805489
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/fetch.sh b/pkgs/development/libraries/qt-5/5.15/fetch.sh
> @@ -1,2 +1,59 @@
> -WGET_ARGS=( http://download.qt.io/official_releases/qt/5.15/5.15.2/submodules/ \
> -            -A '*.tar.xz' )
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p nix-prefetch-scripts jq
> +
> +set -x -e -o pipefail

```suggestion
set -eox pipefail
```
