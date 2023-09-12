From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timoni: add update script
Date: Tue, 12 Sep 2023 20:12:49 +0000
Message-ID: <245835.rc1323512049@nixpkgs.nixlore.dev>
In-Reply-To: <245835.rc1320815050@nixpkgs.nixlore.dev>
References: <245835@nixpkgs.nixlore.dev> <245835.rc1320815050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245835#discussion_r1323512049
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/timoni/update.sh b/pkgs/applications/networking/cluster/timoni/update.sh
> @@ -0,0 +1,49 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -I nixpkgs=./. -i bash -p curl gnused nix jq

You have to be inside the nixpkgs repo, when running the update script, but you shouldn't need to be in the root. You can for example just cd into nixos and try running the script with ../pkgs/.../timoni/update.sh which should also work but currently doesn't

> I'm a little bit new to this.

Don't worry, feel free to ask questions :D
