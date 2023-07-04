From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add script for checking unstable version strings
Date: Tue, 04 Jul 2023 10:55:29 +0000
Message-ID: <241428.rc1251865785@nixpkgs.nixlore.dev>
In-Reply-To: <241428.patch.a3f7ac51b91e@nixpkgs.nixlore.dev>
References: <241428@nixpkgs.nixlore.dev> <241428.patch.a3f7ac51b91e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241428#discussion_r1251865785
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/check-unstable-version.sh b/maintainers/scripts/check-unstable-version.sh
> @@ -0,0 +1,107 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p git nix
> +
> +set -o errexit -o nounset -o pipefail

```suggestion
set -eou pipefail
```
