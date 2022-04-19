From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix python3Packages.jaxlibWithCuda
Date: Tue, 19 Apr 2022 06:23:32 +0000
Message-ID: <169279.rc852635452@nixpkgs.nixlore.dev>
In-Reply-To: <169279.patch.4cbce5538865@nixpkgs.nixlore.dev>
References: <169279@nixpkgs.nixlore.dev> <169279.patch.4cbce5538865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169279#discussion_r852635452
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4243,20 +4243,23 @@ in {
>  
>    jaxlib-bin = callPackage ../development/python-modules/jaxlib/bin.nix {
>      cudaSupport = pkgs.config.cudaSupport or false;
> -    inherit (self.tensorflow) cudaPackages;

Why was it using tensorflow's cuda first and no longer?
