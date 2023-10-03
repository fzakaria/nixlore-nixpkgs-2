From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eunomia-cc: init at 1.0.11
Date: Tue, 03 Oct 2023 12:41:46 +0000
Message-ID: <212119.rc1344036365@nixpkgs.nixlore.dev>
In-Reply-To: <212119.rc1343791983@nixpkgs.nixlore.dev>
References: <212119@nixpkgs.nixlore.dev> <212119.rc1343791983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212119#discussion_r1344036365
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/eunomia-bpf/eunomia-cc/default.nix b/pkgs/development/compilers/eunomia-bpf/eunomia-cc/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +        owner = "eunomia-bpf";
> +        repo = "bpftool";
> +        rev = "05940344f5db18d0cb1bc1c42e628f132bc93123";
> +        hash = "sha256-g2gjixfuGwVnFlqCMGLWVPbtKOSpQI+vZwIZciXFPTc=";
> +        fetchSubmodules = true;
> +      };
> +
> +      buildInputs = [ llvmPackages_16.clang llvmPackages_16.libllvm.dev elfutils zlib ];

> So part of the purpose of the fork is the usage of clang libraries?

There were some other modifications in fork https://github.com/eunomia-bpf/bpftool/compare/e1d17ae2570428d480c58ebaad296bf7591bb133...05940344f5db18d0cb1bc1c42e628f132bc93123
