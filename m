From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers: Add writeFSharp and makeFSharpWriter functions to writers
Date: Fri, 25 Feb 2022 08:15:01 +0000
Message-ID: <161504.rc814558550@nixpkgs.nixlore.dev>
In-Reply-To: <161504.patch.81998d0a1ded@nixpkgs.nixlore.dev>
References: <161504@nixpkgs.nixlore.dev> <161504.patch.81998d0a1ded@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161504#discussion_r814558550
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/default.nix b/pkgs/build-support/writers/default.nix
> @@ -301,6 +301,42 @@ let
>    writePyPy3Bin = name:
>      writePyPy3 "/bin/${name}";
>  
> +
> +  makeFSharpWriter = { dotnet-sdk ? pkgs.dotnet-sdk, fsi-flags ? "", nugetDeps ? _: [] }: nameOrPath:

maybe we should name `nugetDeps` `libraries` like in the other writers? could be nice to have a common interface
