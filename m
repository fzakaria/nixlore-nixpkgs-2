From: "MaxHearnden" <MaxHearnden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.libfuse3: disable tests
Date: Fri, 28 Apr 2023 10:12:22 +0000
Message-ID: <228618.rc1180216687@nixpkgs.nixlore.dev>
In-Reply-To: <228618.rc1179810962@nixpkgs.nixlore.dev>
References: <228618@nixpkgs.nixlore.dev> <228618.rc1179810962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228618#discussion_r1180216687
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2629,4 +2629,6 @@ self: super: {
>    llvm-ffi = super.llvm-ffi.override {
>      LLVM = pkgs.llvmPackages_13.libllvm;
>    };
> +
> +  libfuse3 = dontCheck super.libfuse3;

done
