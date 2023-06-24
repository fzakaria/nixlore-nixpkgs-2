From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Create a .NET maintainers team
Date: Sat, 24 Jun 2023 08:51:03 +0000
Message-ID: <239360.rc1240643978@nixpkgs.nixlore.dev>
In-Reply-To: <239360.rc1239875274@nixpkgs.nixlore.dev>
References: <239360@nixpkgs.nixlore.dev> <239360.rc1239875274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239360#discussion_r1240643978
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

Ok, it appears I misunderstood how CODEOWNERS works. It requires write access to the repository, and from the members of the .NET team only @IvarWithoutBones has commit access I think. I removed the rest of the members so that the file stays valid.



> > The top comment in CODEOWNERS mentioned issues with teams and said to define each member separately.
> 
> The comment says that's because most teams don't have write access. We could have a dotnet team that does, nothing speaking against that in principle.

Maybe @RaitoBezarius or somebody else can shine more light on this, but I don't think any NixOS team have write access? I believe commit access is handled per-contributor.
