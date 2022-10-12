From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Wed, 12 Oct 2022 23:07:19 +0000
Message-ID: <190129.rc993964384@nixpkgs.nixlore.dev>
In-Reply-To: <190129.r1139812550@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.r1139812550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r993964384
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/sdk/default.nix b/pkgs/development/compilers/dotnet/sdk/default.nix
> @@ -0,0 +1,272 @@
> [...]
> +, testers
> +, dotnet-sdk
> +, buildNetSdk
> +, dotnetCorePackages
> +}:
> +
> +let
> +  rids = { "x86_64-linux" = "linux-x64"; };

Is this still needed with the `runtimeIdentifierMap`?
