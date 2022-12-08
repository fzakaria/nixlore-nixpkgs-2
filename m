From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: improve rid handling
Date: Thu, 08 Dec 2022 17:32:34 +0000
Message-ID: <194276.rc1043634807@nixpkgs.nixlore.dev>
In-Reply-To: <194276.rc1043020145@nixpkgs.nixlore.dev>
References: <194276@nixpkgs.nixlore.dev> <194276.rc1043020145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194276#discussion_r1043634807
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -73,6 +71,7 @@
>  , buildType ? "Release"
>    # If set to true, builds the application as a self-contained - removing the runtime dependency on dotnet
>  , selfContainedBuild ? false
> +, useAppHost ? true

> Surely anything that can be built from source should be. The fact that you don't see the benefit of this makes me worry that it's an uphill battle. I'd love to discuss that but it's a little off-topic for here.

If you want, you can open an issue and we can discuss that there
