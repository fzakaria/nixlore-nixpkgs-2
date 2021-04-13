From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypress: add updateScript
Date: Tue, 13 Apr 2021 13:39:11 +0000
Message-ID: <110562.rc612456028@nixpkgs.nixlore.dev>
In-Reply-To: <110562.patch.57454d5d19d1@nixpkgs.nixlore.dev>
References: <110562@nixpkgs.nixlore.dev> <110562.patch.57454d5d19d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110562#discussion_r612456028
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/cypress/update.sh b/pkgs/development/web/cypress/update.sh
> @@ -0,0 +1,10 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p common-updater-scripts curl jq
> +
> +set -eu -o pipefail

```suggestion
set -euo pipefail
```
