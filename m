From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init at 1.2.1
Date: Fri, 11 Mar 2022 22:25:09 +0000
Message-ID: <152160.rc825159736@nixpkgs.nixlore.dev>
In-Reply-To: <152160.r907846330@nixpkgs.nixlore.dev>
References: <152160@nixpkgs.nixlore.dev> <152160.r907846330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152160#discussion_r825159736
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/funkwhale/update.sh b/pkgs/servers/web-apps/funkwhale/update.sh
> @@ -0,0 +1,36 @@
> +#!/usr/bin/env nix-shell
> +#! nix-shell -i oil -p jq sd nix-prefetch-git ripgrep moreutils oil nixUnstable prefetch-yarn-deps

is there a need for ripgrep?
