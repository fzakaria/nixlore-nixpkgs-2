From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.datatable: 0.10.1 -> 0.11.0, fix build
Date: Sun, 27 Sep 2020 17:15:07 +0000
Message-ID: <98688.rc495594330@nixpkgs.nixlore.dev>
In-Reply-To: <98688.rc495593006@nixpkgs.nixlore.dev>
References: <98688@nixpkgs.nixlore.dev> <98688.rc495593006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98688#discussion_r495594330
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1460,7 +1460,7 @@ in {
>    datashape = callPackage ../development/python-modules/datashape { };
>  
>    datatable =
> -    callPackage ../development/python-modules/datatable { inherit (pkgs.llvmPackages) openmp libcxx libcxxabi; };
> +    callPackage ../development/python-modules/datatable { inherit (pkgs.llvmPackages) libcxx; };

Agreed.
