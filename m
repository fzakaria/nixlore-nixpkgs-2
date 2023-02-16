From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyseerr: init at 1.4.1
Date: Thu, 16 Feb 2023 20:55:03 +0000
Message-ID: <216037.rc1109013609@nixpkgs.nixlore.dev>
In-Reply-To: <216037.patch.fc86b2ce077b@nixpkgs.nixlore.dev>
References: <216037@nixpkgs.nixlore.dev> <216037.patch.fc86b2ce077b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216037#discussion_r1109013609
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jellyseerr/update.sh b/pkgs/servers/jellyseerr/update.sh
> @@ -0,0 +1,42 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p nix curl jq prefetch-yarn-deps nix-prefetch-github
> +
> +ORG="Fallenbagel"
> +PROJ="jellyseerr"
> +
> +if [ "$#" -gt 1 ] || [[ "$1" == -* ]]; then

```suggestion
if [[ "$#" -gt 1 || "$1" == -* ]]; then
```
