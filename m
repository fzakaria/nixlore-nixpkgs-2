From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Create a .NET maintainers team
Date: Fri, 23 Jun 2023 14:15:23 +0000
Message-ID: <239360.rc1239875274@nixpkgs.nixlore.dev>
In-Reply-To: <239360.patch.64c5f8b2cc29@nixpkgs.nixlore.dev>
References: <239360@nixpkgs.nixlore.dev> <239360.patch.64c5f8b2cc29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239360#discussion_r1239875274
X-GitHub-Login: fricklerhandwerk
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

```suggestion
/pkgs/test/dotnet                   @IvarWithoutBones @mdarocha @corngood @raphaelr @JamieMagee
/doc/languages-frameworks/dotnet.section.md @IvarWithoutBones @mdarocha @corngood @raphaelr @JamieMagee
```

Please don't forget to also maintain related documentation. @NixOS/documentation-team is glad to assist with global questions.
