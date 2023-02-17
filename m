From: "slwst" <slwst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adi1090x-plymouth-themes: init at 2020-12-28
Date: Fri, 17 Feb 2023 17:25:08 +0000
Message-ID: <215693.rc1110113426@nixpkgs.nixlore.dev>
In-Reply-To: <215693.rc1108976587@nixpkgs.nixlore.dev>
References: <215693@nixpkgs.nixlore.dev> <215693.rc1108976587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215693#discussion_r1110113426
X-GitHub-Login: slwst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/adi1090x-plymouth-themes/update.sh b/pkgs/data/themes/adi1090x-plymouth-themes/update.sh
> @@ -0,0 +1,24 @@
> +#!/usr/bin/env nix-shell
> +#! nix-shell -i bash -p nix-prefetch jq
> +
> +theme_archives=$(curl --silent https://api.github.com/repos/adi1090x/files/git/trees/master\?recursive=1 \

Added this to `update.sh` and tested with a fine-grained access token with only the Public Repositories (read only) permission.
