From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adguardhome: add support for platforms other than x86_64-linux
Date: Sat, 22 May 2021 13:43:06 +0000
Message-ID: <124026.rc637405663@nixpkgs.nixlore.dev>
In-Reply-To: <124026.patch.12c6592208ce@nixpkgs.nixlore.dev>
References: <124026@nixpkgs.nixlore.dev> <124026.patch.12c6592208ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124026#discussion_r637405663
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/adguardhome/update.sh b/pkgs/servers/adguardhome/update.sh
> @@ -0,0 +1,37 @@
> +#! /usr/bin/env nix-shell
> +#! nix-shell -i bash -p nix-prefetch jq

```suggestion
#! nix-shell -i bash -p curl gnugrep nix-prefetch jq
```
