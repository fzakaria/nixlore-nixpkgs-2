From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Create a .NET maintainers team
Date: Fri, 23 Jun 2023 16:39:42 +0000
Message-ID: <239360.rc1240026982@nixpkgs.nixlore.dev>
In-Reply-To: <239360.rc1239875274@nixpkgs.nixlore.dev>
References: <239360@nixpkgs.nixlore.dev> <239360.rc1239875274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239360#discussion_r1240026982
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -289,9 +289,9 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
> [...]
>  
>  # Dotnet
> -/pkgs/build-support/dotnet          @IvarWithoutBones
> -/pkgs/development/compilers/dotnet  @IvarWithoutBones
> -
> +/pkgs/build-support/dotnet          @IvarWithoutBones @mdarocha @corngood @raphaelr @JamieMagee
> +/pkgs/development/compilers/dotnet  @IvarWithoutBones @mdarocha @corngood @raphaelr @JamieMagee
> +/pkgs/test/dotnet                   @IvarWithoutBones @mdarocha @corngood @raphaelr @JamieMagee

It doesn't, the teams.nix is extra metadata for various Nixpkgs scripts. You still need to create the team separately.
