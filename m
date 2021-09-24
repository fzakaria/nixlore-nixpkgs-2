From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDotnetModule: init
Date: Fri, 24 Sep 2021 13:47:33 +0000
Message-ID: <139222.rc715627854@nixpkgs.nixlore.dev>
In-Reply-To: <139222.patch.a87e6645dd58@nixpkgs.nixlore.dev>
References: <139222@nixpkgs.nixlore.dev> <139222.patch.a87e6645dd58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139222#discussion_r715627854
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dotnet.section.md b/doc/languages-frameworks/dotnet.section.md
> @@ -70,6 +70,39 @@ The `dotnetCorePackages.sdk` contains both a runtime and the full sdk of a given
>  
>  ## Packaging a Dotnet Application {#packaging-a-dotnet-application}
>  
> -Ideally, we would like to build against the sdk, then only have the dotnet runtime available in the runtime closure.
> +To package Dotnet applications, you can use `buildDotnetModule`. This has similar arguments to `stdenv.mkDerivation`, with the following additions:
> +
> +* `projectFile` has to be used for specifying the dotnet project file. These usually have `.sln` or `.csproj` file extensions.

```suggestion
* `projectFile` has to be used for specifying the dotnet project file relative to the source root. These usually have `.sln` or `.csproj` file extensions.
```
