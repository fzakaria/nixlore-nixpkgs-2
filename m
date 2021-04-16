From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mikutter: 4.0.0 -> 4.1.4
Date: Fri, 16 Apr 2021 17:17:35 +0000
Message-ID: <119454.rc615007271@nixpkgs.nixlore.dev>
In-Reply-To: <119454.patch.ce0466244cda@nixpkgs.nixlore.dev>
References: <119454@nixpkgs.nixlore.dev> <119454.patch.ce0466244cda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119454#discussion_r615007271
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/mikutter/update.sh b/pkgs/applications/networking/instant-messengers/mikutter/update.sh
> @@ -0,0 +1,51 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p bundler bundix curl jq common-updater-scripts
> +# shellcheck shell=bash
> +
> +set -euxo pipefail

```suggestion
set -euo pipefail
```
