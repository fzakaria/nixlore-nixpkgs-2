From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eunomia-cc: init at 1.0.11
Date: Thu, 05 Oct 2023 13:21:09 +0000
Message-ID: <212119.rc1347411655@nixpkgs.nixlore.dev>
In-Reply-To: <212119@nixpkgs.nixlore.dev>
References: <212119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212119#discussion_r1347411655
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/eunomia-bpf/eunomia-cc/default.nix b/pkgs/development/compilers/eunomia-bpf/eunomia-cc/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +, rustPlatform
> +, pkg-config
> +, llvmPackages_16
> +, elfutils
> +, zlib
> +}:
> +let
> +  bpftool = stdenv.mkDerivation {

Please explain in a comment why does the fork is used, and why isn't bpftool from `all-packages.nix` is not used.
