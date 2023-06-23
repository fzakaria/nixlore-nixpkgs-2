From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Create a .NET maintainers team
Date: Fri, 23 Jun 2023 14:18:54 +0000
Message-ID: <239360.rc1239879709@nixpkgs.nixlore.dev>
In-Reply-To: <239360.rc1239875274@nixpkgs.nixlore.dev>
References: <239360@nixpkgs.nixlore.dev> <239360.rc1239875274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239360#discussion_r1239879709
X-GitHub-Login: mdarocha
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

The top comment in CODEOWNERS mentioned issues with teams and said to define each member separately.

I assumed the teams.nix file creates github teams automatically?
