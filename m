From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prowlarr: init at 0.1.1.978
Date: Sun, 03 Oct 2021 14:35:13 +0000
Message-ID: <136039.rc720837903@nixpkgs.nixlore.dev>
In-Reply-To: <136039.patch.4228bbe0b2a7@nixpkgs.nixlore.dev>
References: <136039@nixpkgs.nixlore.dev> <136039.patch.4228bbe0b2a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136039#discussion_r720837903
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/prowlarr/update.sh b/pkgs/servers/prowlarr/update.sh
> @@ -0,0 +1,55 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl gnused nix-prefetch jq
> +
> +set -e

```suggestion
set -eou pipefail
```
