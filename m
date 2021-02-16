From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] go: default to 1.16, use binary bootstrap for all platforms
Date: Tue, 16 Feb 2021 20:43:20 +0000
Message-ID: <113230.rc577124093@nixpkgs.nixlore.dev>
In-Reply-To: <113230.patch.79302551aad7@nixpkgs.nixlore.dev>
References: <113230@nixpkgs.nixlore.dev> <113230.patch.79302551aad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113230#discussion_r577124093
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/print-hashes.sh b/pkgs/development/compilers/go/print-hashes.sh
> @@ -0,0 +1,15 @@
> +#!/usr/bin/env bash

```suggestion
#!/usr/bin/env nix-shell
#!nix-shell -p bash -p jq -p curl -i bash
```
