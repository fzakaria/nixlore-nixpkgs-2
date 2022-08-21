From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ante: init at unstable-2022-08-22
Date: Sun, 21 Aug 2022 02:41:28 +0000
Message-ID: <187607.rc950776637@nixpkgs.nixlore.dev>
In-Reply-To: <187607.patch.71249330b355@nixpkgs.nixlore.dev>
References: <187607@nixpkgs.nixlore.dev> <187607.patch.71249330b355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187607#discussion_r950776637
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ante/default.nix b/pkgs/development/compilers/ante/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +      export LLVM_SYS_${llvm-sys-ver}_PREFIX=${llvmPackages_13.llvm.dev}
> +      export ANTE_STDLIB_DIR=$out/lib;
> +      export RUST_BACKTRACE=1
> +      mkdir -p $ANTE_STDLIB_DIR;
> +      cp -r $src/stdlib/* $ANTE_STDLIB_DIR;
> +    '';
> +
> +  doCheck = true;

I think this is the default.
