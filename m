From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polar-bookshelf: add version 1.100.14
Date: Wed, 10 Mar 2021 08:48:55 +0000
Message-ID: <115674.rc591226111@nixpkgs.nixlore.dev>
In-Reply-To: <115674.patch.fd34738677a4@nixpkgs.nixlore.dev>
References: <115674@nixpkgs.nixlore.dev> <115674.patch.fd34738677a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115674#discussion_r591226111
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/polar-bookshelf/1.100.14.nix b/pkgs/applications/misc/polar-bookshelf/1.100.14.nix
> @@ -0,0 +1,91 @@
> [...]
> +  runtimeLibs = lib.makeLibraryPath [ libudev0-shim glibc curl openssl libnghttp2 ];
> +
> +  unpackPhase = "dpkg-deb -x $src .";
> +
> +  installPhase = ''
> +    mkdir -p $out/share/polar-bookshelf
> +    mkdir -p $out/bin
> +    mkdir -p $out/lib

```suggestion
    mkdir -p $out/share/polar-bookshelf $out/bin $out/lib
```
