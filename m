From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenvBootstrapTools: native aarch64-darwin build
Date: Sun, 23 Apr 2023 15:58:36 +0000
Message-ID: <202347.rc1174604911@nixpkgs.nixlore.dev>
In-Reply-To: <202347.rc1174597502@nixpkgs.nixlore.dev>
References: <202347@nixpkgs.nixlore.dev> <202347.rc1174597502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202347#discussion_r1174604911
X-GitHub-Login: stephank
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

See: https://github.com/NixOS/nixpkgs/pull/202347/files#r1060701648

There's a tracking PR for new bootstrap tools: https://github.com/NixOS/nixpkgs/issues/222717
