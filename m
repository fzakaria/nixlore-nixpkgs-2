From: "sebastianblunt" <sebastianblunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyberchef: init at 9.37.3
Date: Sun, 15 May 2022 19:42:23 +0000
Message-ID: <168222.rc873215703@nixpkgs.nixlore.dev>
In-Reply-To: <168222.rc872952385@nixpkgs.nixlore.dev>
References: <168222@nixpkgs.nixlore.dev> <168222.rc872952385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168222#discussion_r873215703
X-GitHub-Login: sebastianblunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cyberchef/generate.sh b/pkgs/tools/misc/cyberchef/generate.sh
> @@ -0,0 +1,21 @@
> +#!/usr/bin/env nix-shell
> +#! nix-shell -i bash -p nodePackages.node2nix jq gnutar gzip curl moreutils
> +set -euo pipefail
> +
> +VERSION=9.37.3
> +

Ah, I didn't know the bot could run scripts like that.

It should work now, when running locally it produces a reasonable diff and then errors on `fatal: path 'pkgs/tools/misc/cyberchef/default.nix' exists on disk, but not in 'remotes/upstream/master'`
