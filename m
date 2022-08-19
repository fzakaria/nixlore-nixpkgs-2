From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.combinePackages: refactor
Date: Fri, 19 Aug 2022 00:26:21 +0000
Message-ID: <187118.rc949700178@nixpkgs.nixlore.dev>
In-Reply-To: <187118.patch.01dd4610f8aa@nixpkgs.nixlore.dev>
References: <187118@nixpkgs.nixlore.dev> <187118.patch.01dd4610f8aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187118#discussion_r949700178
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/combine-packages.nix b/pkgs/development/compilers/dotnet/combine-packages.nix
> @@ -3,18 +3,29 @@ packages:
>  let cli = builtins.head packages;

`meta.description` and the documentation should communicate the first package is used for the CLI.

I do think that's still a bit unclear, what do you think about changing it to be a bit more explicit, by making `cli` and `packages` seperate required function arguments?
