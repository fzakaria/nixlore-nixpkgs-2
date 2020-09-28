From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photoprism: init at 2020-09-21
Date: Mon, 28 Sep 2020 16:24:46 +0000
Message-ID: <99016.rc496078485@nixpkgs.nixlore.dev>
In-Reply-To: <99016.patch.72a1547b4a91@nixpkgs.nixlore.dev>
References: <99016@nixpkgs.nixlore.dev> <99016.patch.72a1547b4a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99016#discussion_r496078485
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/photoprism/generate-dependencies.sh b/pkgs/servers/web-apps/photoprism/generate-dependencies.sh
> @@ -0,0 +1,8 @@
> +#!/usr/bin/env nix-shell
> +#! nix-shell -i bash -p nodePackages.node2nix

This currently needs a development build of https://github.com/svanderburg/node2nix because it depends on svanderburg/node2nix#199
