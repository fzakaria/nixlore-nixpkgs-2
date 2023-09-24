From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: add update script
Date: Sun, 24 Sep 2023 15:18:45 +0000
Message-ID: <245211.rc1335202978@nixpkgs.nixlore.dev>
In-Reply-To: <245211.patch.e286ed3aed97@nixpkgs.nixlore.dev>
References: <245211@nixpkgs.nixlore.dev> <245211.patch.e286ed3aed97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245211#discussion_r1335202978
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/qq/update.sh b/pkgs/applications/networking/instant-messengers/qq/update.sh
> @@ -0,0 +1,46 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl nix-prefetch-git jq

```suggestion
#!nix-shell -i bash --pure -p git nix curl nix-prefetch-git jq
```
