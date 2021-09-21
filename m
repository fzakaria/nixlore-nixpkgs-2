From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluxcd: add updateScript
Date: Tue, 21 Sep 2021 18:54:20 +0000
Message-ID: <138776.rc713332087@nixpkgs.nixlore.dev>
In-Reply-To: <138776.patch.524befd61049@nixpkgs.nixlore.dev>
References: <138776@nixpkgs.nixlore.dev> <138776.patch.524befd61049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138776#discussion_r713332087
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/fluxcd/update.sh b/pkgs/applications/networking/cluster/fluxcd/update.sh
> @@ -0,0 +1,33 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl jq

```suggestion
#!nix-shell -i bash -p curl gnused jq
```
