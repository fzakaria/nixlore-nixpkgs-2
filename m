From: "jdreaver" <jdreaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prowlarr: init at 0.1.1.978
Date: Sun, 10 Oct 2021 16:27:57 +0000
Message-ID: <136039.rc725664056@nixpkgs.nixlore.dev>
In-Reply-To: <136039.rc720837903@nixpkgs.nixlore.dev>
References: <136039@nixpkgs.nixlore.dev> <136039.rc720837903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136039#discussion_r725664056
X-GitHub-Login: jdreaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/prowlarr/update.sh b/pkgs/servers/prowlarr/update.sh
> @@ -0,0 +1,55 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl gnused nix-prefetch jq
> +
> +set -e

Probably not! I'll make this change too.
