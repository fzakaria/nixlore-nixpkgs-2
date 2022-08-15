From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnisharp-roslyn: 1.38.2 -> 1.39.1
Date: Mon, 15 Aug 2022 12:59:38 +0000
Message-ID: <182409.rc945700270@nixpkgs.nixlore.dev>
In-Reply-To: <182409.patch.1165297de733@nixpkgs.nixlore.dev>
References: <182409@nixpkgs.nixlore.dev> <182409.patch.1165297de733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182409#discussion_r945700270
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/omnisharp-roslyn/updater.sh b/pkgs/development/tools/omnisharp-roslyn/updater.sh
> @@ -0,0 +1,66 @@
> +#! /usr/bin/env nix-shell
> +#! nix-shell -i bash -p curl jq common-updater-scripts nuget-to-nix
> +# shellcheck shell=bash
> +
> +# WARNING: you need BOTH .NET 7 and 6 to run this script (and they must be on your path

Can this be handled by the shebang?
