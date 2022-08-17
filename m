From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init at 1.2.1
Date: Wed, 17 Aug 2022 09:41:36 +0000
Message-ID: <152160.rc947694947@nixpkgs.nixlore.dev>
In-Reply-To: <152160.patch.829913b62f60@nixpkgs.nixlore.dev>
References: <152160@nixpkgs.nixlore.dev> <152160.patch.829913b62f60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152160#discussion_r947694947
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/funkwhale/update b/pkgs/servers/web-apps/funkwhale/update
> @@ -0,0 +1,36 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i oil -p jq sd nix-prefetch-git moreutils oil nixUnstable prefetch-yarn-deps

```suggestion
#!nix-shell -i oil -p jq sd nix-prefetch-git moreutils oil nix prefetch-yarn-deps
```
