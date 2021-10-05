From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: cleanup; point dotnet-sdk alias to 5.0; remove unsupported SDKs
Date: Tue, 05 Oct 2021 15:08:02 +0000
Message-ID: <139571.rc722339513@nixpkgs.nixlore.dev>
In-Reply-To: <139571.patch.eca667180beb@nixpkgs.nixlore.dev>
References: <139571@nixpkgs.nixlore.dev> <139571.patch.eca667180beb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139571#discussion_r722339513
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -402,17 +402,13 @@ with pkgs;
>  
>    dotnetCorePackages = recurseIntoAttrs (callPackage ../development/compilers/dotnet {});
>  
> -  dotnet-sdk = dotnetCorePackages.sdk_2_1;

or this?
