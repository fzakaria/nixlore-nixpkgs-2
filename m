From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] formula: update, add update script and unbreak darwin
Date: Wed, 22 Jun 2022 11:16:36 +0000
Message-ID: <178481.rc903609997@nixpkgs.nixlore.dev>
In-Reply-To: <178481.patch.354c51a748d6@nixpkgs.nixlore.dev>
References: <178481@nixpkgs.nixlore.dev> <178481.patch.354c51a748d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178481#discussion_r903609997
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/formula/default.nix b/pkgs/applications/science/logic/formula/default.nix
> @@ -7,23 +7,27 @@ buildDotnetModule rec {
> [...]
> +    sha256 = "sha256-2ulv//YV3OqrfFltgUCeDe4rOPC0qqJ+80/D2lIoih8=";
>    };
>  
>    nugetDeps = ./nuget.nix;
>    projectFile = "Src/CommandLine/CommandLine.csproj";
>  
> +  dotnet-runtime = dotnetCorePackages.runtime_6_0;
> +  dotnet-sdk = dotnetCorePackages.sdk_6_0;

This is the default 
```suggestion
```
