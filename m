From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ttyd: 1.6.1 -> 1.6.3, generate blob from source
Date: Thu, 04 Feb 2021 21:38:05 +0000
Message-ID: <110978.rc570560766@nixpkgs.nixlore.dev>
In-Reply-To: <110978.patch.9a71251fd2cf@nixpkgs.nixlore.dev>
References: <110978@nixpkgs.nixlore.dev> <110978.patch.9a71251fd2cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110978#discussion_r570560766
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ttyd/update.sh b/pkgs/servers/ttyd/update.sh
> @@ -0,0 +1,10 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p yarn2nix curl

```suggestion
#!nix-shell -i bash -p curl gnugrep yarn2nix
```
