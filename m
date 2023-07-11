From: "yboettcher" <yboettcher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensycl: init at 0.9.4
Date: Tue, 11 Jul 2023 19:46:27 +0000
Message-ID: <236274.rc1260205890@nixpkgs.nixlore.dev>
In-Reply-To: <236274.rc1259257728@nixpkgs.nixlore.dev>
References: <236274@nixpkgs.nixlore.dev> <236274.rc1259257728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236274#discussion_r1260205890
X-GitHub-Login: yboettcher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/opensycl/default.nix b/pkgs/development/compilers/opensycl/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    boost
> +    llvmPackages_15.openmp
> +    llvmPackages_15.libclang.dev
> +    llvmPackages_15.llvm
> +  ] ++ lib.optionals rocmSupport [
> +    hip
> +    rocm-runtime
> +  ];

Done
