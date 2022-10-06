From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] minetestWithPackages,minetestPackages: init (minetest bundled with mods and games, package set generated from ContentDB)
Date: Thu, 06 Oct 2022 12:37:30 +0000
Message-ID: <194749.rc988995294@nixpkgs.nixlore.dev>
In-Reply-To: <194749.patch.b5fe77f55911@nixpkgs.nixlore.dev>
References: <194749@nixpkgs.nixlore.dev> <194749.patch.b5fe77f55911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194749#discussion_r988995294
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -288,3 +288,8 @@
>  # Dotnet
>  /pkgs/build-support/dotnet          @IvarWithoutBones
>  /pkgs/development/compilers/dotnet  @IvarWithoutBones
> +
> +# Minetest
> +# TODO I don't have commit access though... should I just remove this?
> +/pkgs/games/minetest                                       @fgaz
> +/maintainers/scripts/update-minetest-packages.tcl          @fgaz

I'd like to have this, but it looks like this _needs_ commit access... is there no way around this? Should I remove this change?
