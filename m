From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpra: 4.0.2 -> 4.0.6, add update script
Date: Sun, 10 Jan 2021 20:42:43 +0000
Message-ID: <108969.rc554620069@nixpkgs.nixlore.dev>
In-Reply-To: <108969.rc554618580@nixpkgs.nixlore.dev>
References: <108969@nixpkgs.nixlore.dev> <108969.rc554618580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108969#discussion_r554620069
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xpra/update.sh b/pkgs/tools/X11/xpra/update.sh
> @@ -0,0 +1,6 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl gnused common-updater-scripts
> +
> +testing=bullseye  # Current Debian testing distribution

Yep. They don't seem to have any rolling release distros on there, and I couldn't find a spot on xpra.org that lists the most recent stable version besides this one.

EDIT: I might be able to try something else though, hold on
