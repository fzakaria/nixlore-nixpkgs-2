From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenvBootstrapTools: native aarch64-darwin build
Date: Sun, 23 Apr 2023 18:37:36 +0000
Message-ID: <202347.rc1174625379@nixpkgs.nixlore.dev>
In-Reply-To: <202347.rc1174597502@nixpkgs.nixlore.dev>
References: <202347@nixpkgs.nixlore.dev> <202347.rc1174597502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202347#discussion_r1174625379
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
> @@ -204,98 +203,42 @@ in rec {
> [...]
> +      echo "file tools ${build}/on-server/bootstrap-tools.nar.xz" >> $out/nix-support/hydra-build-products
>      '';
>    };
>  
>    bootstrapLlvmVersion = llvmPackages.llvm.version;
>  
>    bootstrapFiles = {
> -    sh      = "${build}/on-server/sh";

Ah ok. I just track [eval errors](https://github.com/NixOS/nixpkgs/issues/213826). I would have appreciated a throw or assert (in that case the :p can continue)
