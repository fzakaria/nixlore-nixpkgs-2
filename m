From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] osl: 1.10.9 -> 1.11.14.2
Date: Mon, 05 Jul 2021 18:31:12 +0000
Message-ID: <129248.rc664083732@nixpkgs.nixlore.dev>
In-Reply-To: <129248.patch.71d8de809316@nixpkgs.nixlore.dev>
References: <129248@nixpkgs.nixlore.dev> <129248.patch.71d8de809316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129248#discussion_r664083732
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/osl/default.nix b/pkgs/development/compilers/osl/default.nix
> @@ -1,34 +1,44 @@
> [...]
>    buildInputs = [
> -     zlib openexr openimageio llvm
> +    zlib openexr openimageio2
> +    llvmPackages.llvm llvmPackages.clang-unwrapped
>       partio pugixml
>       util-linux # needed just for hexdump
> -     python # CMake doesn't check this?
> +     python3 # CMake doesn't check this?

```suggestion
    python3 # CMake doesn't check this?
```
