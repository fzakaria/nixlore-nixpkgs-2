From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jsonnet: add output with html documentation
Date: Mon, 05 Jul 2021 16:31:56 +0000
Message-ID: <128990.rc664042863@nixpkgs.nixlore.dev>
In-Reply-To: <128990.patch.d57e26eb95ad@nixpkgs.nixlore.dev>
References: <128990@nixpkgs.nixlore.dev> <128990.patch.d57e26eb95ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128990#discussion_r664042863
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jsonnet/default.nix b/pkgs/development/compilers/jsonnet/default.nix
> @@ -19,12 +22,20 @@ stdenv.mkDerivation rec {
> [...]
> +
>    installPhase = ''
>      mkdir -p $out/bin $out/lib $out/include
>      cp jsonnet $out/bin/
>      cp jsonnetfmt $out/bin/
>      cp libjsonnet*.so $out/lib/
>      cp -a include/*.h $out/include/
> +    mkdir -p $out/share/doc/jsonnet

```suggestion
    mkdir -p $out/bin $out/lib $out/include $out/share/doc/jsonnet
    cp jsonnet $out/bin/
    cp jsonnetfmt $out/bin/
    cp libjsonnet*.so $out/lib/
    cp -a include/*.h $out/include/
```
