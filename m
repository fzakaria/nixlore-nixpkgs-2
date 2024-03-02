From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Sat, 02 Mar 2024 03:06:01 +0000
Message-ID: <190129.rc1509873210@nixpkgs.nixlore.dev>
In-Reply-To: <190129.patch.043eab9a5ac2@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.patch.043eab9a5ac2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r1509873210
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/common.nix b/pkgs/development/compilers/dotnet/common.nix
> @@ -0,0 +1,48 @@
> [...]
> +, lib
> +, writeText
> +, testers
> +, runCommand
> +}: type: args: stdenv.mkDerivation (finalAttrs: args // {
> +  doInstallCheck = true;
> +
> +  # TODO: this should probably be postInstallCheck, see TODO in build-dotnet.nix

There's no TODO in build-dotnet.nix
