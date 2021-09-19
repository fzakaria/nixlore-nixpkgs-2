From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] camlboot: init unstable-2021-09-08
Date: Sun, 19 Sep 2021 21:46:04 +0000
Message-ID: <138519.rc711807709@nixpkgs.nixlore.dev>
In-Reply-To: <138519.patch.d6178b0465af@nixpkgs.nixlore.dev>
References: <138519@nixpkgs.nixlore.dev> <138519.patch.d6178b0465af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138519#discussion_r711807709
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ocaml/camlboot.nix b/pkgs/development/compilers/ocaml/camlboot.nix
> @@ -0,0 +1,57 @@
> [...]
> +    patchShebangs compile_stdlib.sh
> +    patchShebangs miniml/interp/cvt_emit.sh
> +    patchShebangs miniml/interp/depend.sh
> +    patchShebangs miniml/interp/genfileopt.sh
> +    patchShebangs miniml/interp/interp
> +    patchShebangs miniml/interp/lex.sh
> +    patchShebangs miniml/interp/make_opcodes.sh
> +    patchShebangs timed.sh

```suggestion
    patchShebangs \
      compile_ocamlc.sh \
      compile_stdlib.sh \
      miniml/interp/cvt_emit.sh \
      miniml/interp/depend.sh \
      miniml/interp/genfileopt.sh \
      miniml/interp/interp \
      miniml/interp/lex.sh \
      miniml/interp/make_opcodes.sh \
      timed.sh
```
