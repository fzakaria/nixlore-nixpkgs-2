From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Thu, 08 Sep 2022 12:23:56 +0000
Message-ID: <190129.rc965895498@nixpkgs.nixlore.dev>
In-Reply-To: <190129.rc965515728@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.rc965515728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r965895498
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/omnisharp-roslyn/updater.sh b/pkgs/development/tools/omnisharp-roslyn/updater.sh
> @@ -1,5 +1,5 @@
>  #! /usr/bin/env nix-shell
> -#! nix-shell -i bash -p curl jq common-updater-scripts nuget-to-nix
> +#! nix-shell -i bash -p curl jq common-updater-scripts nuget-to-nix xmlstarlet dotnet-sdk

It actually seems to work for me with both the source and binary sdks.  Could it have something to do with setting RuntimeFrameworkVersion?  In any case, I think it can be removed.
