From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bookstack: init at 0.31.7, nixos/bookstack: init
Date: Tue, 19 Jan 2021 15:35:57 +0000
Message-ID: <109711.rc560268872@nixpkgs.nixlore.dev>
In-Reply-To: <109711.rc559396066@nixpkgs.nixlore.dev>
References: <109711@nixpkgs.nixlore.dev> <109711.rc559396066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109711#discussion_r560268872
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

I didn't mean to say that you should remove it rather someone should add it to nixpkgs.
