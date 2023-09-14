From: "janvotava" <janvotava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timoni: add update script
Date: Thu, 14 Sep 2023 14:08:56 +0000
Message-ID: <245835.rc1326013361@nixpkgs.nixlore.dev>
In-Reply-To: <245835.rc1320815050@nixpkgs.nixlore.dev>
References: <245835@nixpkgs.nixlore.dev> <245835.rc1320815050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245835#discussion_r1326013361
X-GitHub-Login: janvotava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/timoni/update.sh b/pkgs/applications/networking/cluster/timoni/update.sh
> @@ -0,0 +1,49 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -I nixpkgs=./. -i bash -p curl gnused nix jq

Thanks a lot. 

- forced pushed another fix
- also removed version check (because if there was some error, it could end in a broken state in which the version was already updated, but the hashes we're not)
