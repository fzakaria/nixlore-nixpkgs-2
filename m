From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Thu, 08 Sep 2022 12:15:48 +0000
Message-ID: <190129.rc965883923@nixpkgs.nixlore.dev>
In-Reply-To: <190129.rc965511426@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.rc965511426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r965883923
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/sdk/default.nix b/pkgs/development/compilers/dotnet/sdk/default.nix
> @@ -0,0 +1,280 @@
> [...]
> +in pkgs.clangStdenv.mkDerivation rec {
> +  name = "dotnet-sdk";
> +  version = "6.0.108";
> +
> +  src = dotnet-sdk-src;
> +
> +  nativeBuildInputs = [
> +    curl

Everything with `pkgs` is just a mess that I'm in the process of cleaning up.
