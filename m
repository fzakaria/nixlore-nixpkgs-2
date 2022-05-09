From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.16.0 -> 0.23.0
Date: Mon, 09 May 2022 21:16:32 +0000
Message-ID: <157129.rc868472362@nixpkgs.nixlore.dev>
In-Reply-To: <157129.patch.5e3d09b3b0b4@nixpkgs.nixlore.dev>
References: <157129@nixpkgs.nixlore.dev> <157129.patch.5e3d09b3b0b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157129#discussion_r868472362
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tinygo/default.nix b/pkgs/development/compilers/tinygo/default.nix
> @@ -1,64 +1,129 @@
> [...]
> +    cp -a ${compiler-rt.src}/compiler-rt/lib/builtins/* lib/compiler-rt-builtins/
> +
> +    substituteInPlace Makefile \
> +      --replace "\$(TINYGO)" "/build/source/build/tinygo" \
> +      --replace "build/release/tinygo/bin" "$out/bin" \
> +      --replace "build/release/" "$out/share/"
> +
> +    #TODO: Fix mingw and darwin

```suggestion
    # TODO: Fix mingw and darwin
```
