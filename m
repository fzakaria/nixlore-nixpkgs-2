From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Tue, 04 Apr 2023 16:38:18 +0000
Message-ID: <223664.rc1157508122@nixpkgs.nixlore.dev>
In-Reply-To: <223664.r1371357307@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev> <223664.r1371357307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#discussion_r1157508122
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-imports-check-libstdcxx/basic.nix b/pkgs/development/python-modules/python-imports-check-libstdcxx/basic.nix
> @@ -0,0 +1,37 @@
> +{ lib
> +, cmake
> +, pybind11
> +, buildPythonPackage
> +, python3
> +, callPackage
> +}:

nit: alphabetize
