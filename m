From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timoni: add update script
Date: Sat, 09 Sep 2023 23:38:15 +0000
Message-ID: <245835.rc1320666150@nixpkgs.nixlore.dev>
In-Reply-To: <245835.patch.32371a323f24@nixpkgs.nixlore.dev>
References: <245835@nixpkgs.nixlore.dev> <245835.patch.32371a323f24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245835#discussion_r1320666150
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/timoni/update.sh b/pkgs/applications/networking/cluster/timoni/update.sh
> @@ -0,0 +1,49 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -I nixpkgs=./. -i bash -p curl gnused nix

```suggestion
#!nix-shell -I nixpkgs=./. -i bash -p curl gnused nix jq
```
Needs `jq` to run (used in line 10)
