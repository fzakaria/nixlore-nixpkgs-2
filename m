From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] clang-tools: move into llvmPackages
Date: Mon, 27 Nov 2023 10:15:20 +0000
Message-ID: <191698.rc1405933819@nixpkgs.nixlore.dev>
In-Reply-To: <191698.rc1039037950@nixpkgs.nixlore.dev>
References: <191698@nixpkgs.nixlore.dev> <191698.rc1039037950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191698#discussion_r1405933819
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13660,6 +13660,50 @@ with pkgs;
> [...]
> +  };
> +
> +  clang-tools-python_7 = callPackage ../development/tools/clang-tools/python.nix {
> +    llvmPackages = llvmPackages_7;
> +  };
> +
> +  clang-tools-python_8 = callPackage ../development/tools/clang-tools/python.nix {
> +    llvmPackages = llvmPackages_8;

Addressed.
