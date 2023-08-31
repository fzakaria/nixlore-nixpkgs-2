From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Thu, 31 Aug 2023 03:32:37 +0000
Message-ID: <240498.rc1311051860@nixpkgs.nixlore.dev>
In-Reply-To: <240498.rc1310892341@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.rc1310892341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1311051860
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/overrides.nix b/pkgs/development/compilers/cudatoolkit/redist/overrides.nix
> @@ -10,60 +12,92 @@ in
>  
>    libcufile = prev.libcufile.overrideAttrs (oldAttrs: {
>      buildInputs = oldAttrs.buildInputs ++ [
> -      prev.libcublas
> +      prev.libcublas.lib

Fixed in the newest, good catch!
