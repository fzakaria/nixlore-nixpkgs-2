From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blade-formatter: init at 1.41.1
Date: Tue, 11 Jun 2024 21:27:42 +0000
Message-ID: <260000.rc1635499068@nixpkgs.nixlore.dev>
In-Reply-To: <260000.patch.6fe3f6bf8418@nixpkgs.nixlore.dev>
References: <260000@nixpkgs.nixlore.dev> <260000.patch.6fe3f6bf8418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260000#discussion_r1635499068
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blade-formatter/update.sh b/pkgs/by-name/bl/blade-formatter/update.sh
> @@ -0,0 +1,38 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p ripgrep common-updater-scripts prefetch-npm-deps jq

```suggestion
#!nix-shell -i bash -p ripgrep common-updater-scripts prefetch-npm-deps jq sd
```
