From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] purescript: 0.14.3 -> 0.14.4
Date: Thu, 26 Aug 2021 10:11:21 +0000
Message-ID: <135729.rc696489817@nixpkgs.nixlore.dev>
In-Reply-To: <135729.patch.688eef3c0442@nixpkgs.nixlore.dev>
References: <135729@nixpkgs.nixlore.dev> <135729.patch.688eef3c0442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135729#discussion_r696489817
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/purescript/purescript/update.sh b/pkgs/development/compilers/purescript/purescript/update.sh
> @@ -0,0 +1,43 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl jq -I nixpkgs=.

```suggestion
#!nix-shell -i bash -p curl gnused jq -I nixpkgs=.
```
