From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Tue, 24 Jan 2023 19:46:04 +0000
Message-ID: <212328.rc1085841335@nixpkgs.nixlore.dev>
In-Reply-To: <212328@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1085841335
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flutter-engine/default.nix b/pkgs/development/libraries/flutter-engine/default.nix
> @@ -0,0 +1,283 @@
> [...]
> +            "src/buildtools/linux-x64/clang/bin/llvm-pdbutil"
> +            "src/buildtools/linux-x64/clang/bin/llvm-profdata"
> +            "src/buildtools/linux-x64/clang/bin/llvm-rc"
> +            "src/buildtools/linux-x64/clang/bin/llvm-readobj"
> +            "src/buildtools/linux-x64/clang/bin/llvm-size"
> +            "src/buildtools/linux-x64/clang/bin/llvm-symbolizer"
> +            "src/buildtools/linux-x64/clang/bin/llvm-undname"
> +            "src/buildtools/linux-x64/clang/bin/llvm-xray"

refactor

```sh
for f in $out/src/buildtools/linux-x64/clang/bin/*; do
  ...
done
```
