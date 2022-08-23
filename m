From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.combinePackages: refactor
Date: Tue, 23 Aug 2022 22:56:27 +0000
Message-ID: <187118.rc953173490@nixpkgs.nixlore.dev>
In-Reply-To: <187118.rc953161425@nixpkgs.nixlore.dev>
References: <187118@nixpkgs.nixlore.dev> <187118.rc953161425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187118#discussion_r953173490
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/combine-packages.nix b/pkgs/development/compilers/dotnet/combine-packages.nix
> @@ -1,20 +1,34 @@
> [...]
> +#       Possible options raised in #187118:
> +#         1. A separate argument for the CLI (as suggested by IvarWithoutBones
> +#         2. Use the highest version SDK for the CLI (as suggested by GGG)
> +#         3. Something else?
>  let cli = builtins.head packages;
>  in
> -assert lib.assertMsg ((builtins.length packages) != 0)
> +assert lib.assertMsg ((builtins.length packages) < 1)

Oh right, my bad, will make a PR immediately
