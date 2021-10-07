From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: cleanup; point dotnet-sdk alias to 5.0; remove unsupported SDKs
Date: Thu, 07 Oct 2021 19:29:50 +0000
Message-ID: <139571.rc724471797@nixpkgs.nixlore.dev>
In-Reply-To: <139571.rc722339458@nixpkgs.nixlore.dev>
References: <139571@nixpkgs.nixlore.dev> <139571.rc722339458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139571#discussion_r724471797
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -402,17 +402,13 @@ with pkgs;
> [...]
> -
>    dotnet-sdk_2 = dotnetCorePackages.sdk_2_1;
> -
>    dotnet-sdk_3 = dotnetCorePackages.sdk_3_1;
> -
>    dotnet-sdk_5 = dotnetCorePackages.sdk_5_0;
>  
> -  dotnet-netcore = dotnetCorePackages.netcore_2_1;

Added to `pkgs/top-level/aliases.nix` in 008df87507b9493a8aa4e729d5f108fb7608a506
