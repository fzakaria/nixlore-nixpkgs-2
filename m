From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osu-lazer: 2022.1101.0 -> 2022.1228.0
Date: Wed, 28 Dec 2022 19:53:32 +0000
Message-ID: <208019.rc1058558320@nixpkgs.nixlore.dev>
In-Reply-To: <208019.patch.3dba35804ec1@nixpkgs.nixlore.dev>
References: <208019@nixpkgs.nixlore.dev> <208019.patch.3dba35804ec1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208019#discussion_r1058558320
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/osu-lazer/default.nix b/pkgs/games/osu-lazer/default.nix
> @@ -10,22 +10,29 @@
> [...]
>    };
>  
>    projectFile = "osu.Desktop/osu.Desktop.csproj";
>    nugetDeps = ./deps.nix;
>  
> +  # TODO remove in NixOS 22.11
> +  dotnet-sdk = dotnetCorePackages.sdk_6_0;
> +  dotnet-runtime = dotnetCorePackages.runtime_6_0;

Works fine in `master`.
```suggestion
```
