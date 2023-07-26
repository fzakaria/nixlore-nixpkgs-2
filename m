From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: fix reproducible vendor
Date: Wed, 26 Jul 2023 09:46:15 +0000
Message-ID: <245445.rc1274686150@nixpkgs.nixlore.dev>
In-Reply-To: <245445.patch.ef17252dbc75@nixpkgs.nixlore.dev>
References: <245445@nixpkgs.nixlore.dev> <245445.patch.ef17252dbc75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245445#discussion_r1274686150
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tinygo/default.nix b/pkgs/development/compilers/tinygo/default.nix
> @@ -101,12 +101,7 @@ buildGoModule rec {
> [...]
>  
> -    # tinygo needs versioned binaries
> -    mkdir -p $out/libexec/tinygo
> -    ln -s ${lib.getBin clang.cc}/bin/clang $out/libexec/tinygo/clang-${llvmMajor}
> -    ln -s ${lib.getBin lld}/bin/ld.lld $out/libexec/tinygo/ld.lld-${llvmMajor}
> -    ln -s ${lib.getBin lld}/bin/wasm-ld $out/libexec/tinygo/wasm-ld-${llvmMajor}
> -    ln -s ${gdb}/bin/gdb $out/libexec/tinygo/gdb-multiarch
> +

```suggestion
```
