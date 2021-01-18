From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bookstack: init at 0.31.7, nixos/bookstack: init
Date: Mon, 18 Jan 2021 08:42:07 +0000
Message-ID: <109711.rc559396066@nixpkgs.nixlore.dev>
In-Reply-To: <109711.patch.625ca89650b9@nixpkgs.nixlore.dev>
References: <109711@nixpkgs.nixlore.dev> <109711.patch.625ca89650b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109711#discussion_r559396066
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/bookstack/update.sh b/pkgs/servers/web-apps/bookstack/update.sh
> @@ -0,0 +1,40 @@
> +#!/usr/bin/env nix-shell
> +#! nix-shell -i bash -p curl jq nix-update
> +
> +# check if composer2nix is installed
> +if ! command -v composer2nix &> /dev/null; then
> +  echo "Please install composer2nix (https://github.com/svanderburg/composer2nix) to run this script."

We don't have that in nixpkgs?!
