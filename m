From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clazy: init at 1.11
Date: Sun, 09 Apr 2023 01:56:53 +0000
Message-ID: <223254.rc1161180044@nixpkgs.nixlore.dev>
In-Reply-To: <223254.patch.40cf55bfff73@nixpkgs.nixlore.dev>
References: <223254@nixpkgs.nixlore.dev> <223254.patch.40cf55bfff73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223254#discussion_r1161180044
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/clazy/default.nix b/pkgs/development/tools/analysis/clazy/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    sha256 = "sha256-kcl4dUg84fNdizKUS4kpvIKFfajtTRdz+MYUbKcMFvg=";
> +  };
> +
> +  buildInputs = [
> +    llvmPackages.llvm
> +    llvmPackages.clang
> +    llvmPackages.libclang
> +  ];

At least clang goes to nativeBuildInputs. Also you probably want to use clangStdenv instead
