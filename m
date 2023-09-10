From: "janvotava" <janvotava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timoni: add update script
Date: Sun, 10 Sep 2023 03:37:18 +0000
Message-ID: <245835.rc1320683681@nixpkgs.nixlore.dev>
In-Reply-To: <245835.rc1320666150@nixpkgs.nixlore.dev>
References: <245835@nixpkgs.nixlore.dev> <245835.rc1320666150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245835#discussion_r1320683681
X-GitHub-Login: janvotava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/timoni/update.sh b/pkgs/applications/networking/cluster/timoni/update.sh
> @@ -0,0 +1,49 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -I nixpkgs=./. -i bash -p curl gnused nix

Thanks a lot. Forced pushed fix.
