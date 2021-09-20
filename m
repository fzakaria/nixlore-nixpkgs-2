From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] dotnetCorePackages.*_5*: 5.0.0 -> 5.0.10
Date: Mon, 20 Sep 2021 12:14:42 +0000
Message-ID: <138296.rc712110133@nixpkgs.nixlore.dev>
In-Reply-To: <138296.patch.7d13a68879b4@nixpkgs.nixlore.dev>
References: <138296@nixpkgs.nixlore.dev> <138296.patch.7d13a68879b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138296#discussion_r712110133
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/wasabibackend/create_deps.sh b/pkgs/applications/blockchains/wasabibackend/create_deps.sh
> @@ -1,13 +1,26 @@
>  #! /usr/bin/env nix-shell
> -#! nix-shell -i bash -p dotnet-sdk_3 nixfmt
> +#! nix-shell -i bash -p dotnet-sdk_3 jq xmlstarlet curl nixfmt

Please use nixpkgs-fmt. nixfmt enforces stupidly short lines.
