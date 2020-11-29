From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: Add update script; update versions
Date: Sun, 29 Nov 2020 03:48:19 +0000
Message-ID: <105311.rc532150462@nixpkgs.nixlore.dev>
In-Reply-To: <105311.rc532130030@nixpkgs.nixlore.dev>
References: <105311@nixpkgs.nixlore.dev> <105311.rc532130030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105311#discussion_r532150462
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/dart/update.sh b/pkgs/development/interpreters/dart/update.sh
> @@ -0,0 +1,35 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl jq
> +
> +set -euo pipefail
> +
> +CHANNELS=(stable beta dev)
> +declare -A PLATFORMS=(

Regarding the `darwin` platform, or something else? I have addressed the former.
