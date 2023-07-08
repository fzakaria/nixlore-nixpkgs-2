From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Create a .NET maintainers team
Date: Sat, 08 Jul 2023 12:31:13 +0000
Message-ID: <239360.rc1257256769@nixpkgs.nixlore.dev>
In-Reply-To: <239360.rc1239875274@nixpkgs.nixlore.dev>
References: <239360@nixpkgs.nixlore.dev> <239360.rc1239875274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239360#discussion_r1257256769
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

> Maybe @RaitoBezarius or somebody else can shine more light on this, but I don't think any NixOS team have write access? I believe commit access is handled per-contributor.

Yes, I'm not aware of that, do you really need the constant pinging for everything in that tree? If not, consider waiting to have enough work to ask for write access and add only the active members of the .NET in that file.
