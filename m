From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Sat, 04 Mar 2023 01:15:31 +0000
Message-ID: <218265.rc1125189556@nixpkgs.nixlore.dev>
In-Reply-To: <218265.rc1119487327@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.rc1119487327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1125189556
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/flags.nix b/pkgs/development/compilers/cudatoolkit/flags.nix
> @@ -102,38 +88,79 @@ let
> [...]
> +  inherit formatCapabilities;
> +
> +  # cudaArchNameToVersions :: String => String
> +  inherit cudaArchNameToVersions;
> +
> +  # cudaComputeCapabilityToName :: String => String
> +  inherit cudaComputeCapabilityToName;
> +} // formatCapabilities {

I'll just keep things where they are now
