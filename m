From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oil-buku: init at 0.3.2
Date: Wed, 16 Feb 2022 01:09:29 +0000
Message-ID: <160192.rc807449479@nixpkgs.nixlore.dev>
In-Reply-To: <160192.r883818655@nixpkgs.nixlore.dev>
References: <160192@nixpkgs.nixlore.dev> <160192.r883818655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160192#discussion_r807449479
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/oil/update.sh b/pkgs/applications/misc/oil/update.sh
> @@ -0,0 +1,13 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl common-updater-scripts


```suggestion
#!nix-shell -i bash -p curl common-updater-scripts git
```
