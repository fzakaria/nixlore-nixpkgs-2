From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: 0.15.9 -> 0.15.10
Date: Mon, 24 Jul 2023 14:18:36 +0000
Message-ID: <244805.rc1272332142@nixpkgs.nixlore.dev>
In-Reply-To: <244805.patch.06fe60288c8b@nixpkgs.nixlore.dev>
References: <244805@nixpkgs.nixlore.dev> <244805.patch.06fe60288c8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244805#discussion_r1272332142
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/purescript/purescript/default.nix b/pkgs/development/compilers/purescript/purescript/default.nix
> @@ -28,17 +28,17 @@ in stdenv.mkDerivation rec {
> [...]
>        fetchurl {
>          url = "https://github.com/${pname}/${pname}/releases/download/v${version}/macos-arm64.tar.gz";
> -        sha256 = "16ci26pgrw0zmnyn1zj129y9624cqwzrhqglc8mgfg4k7rxvqy2a";
> +        sha256 = "1pk6mkjy09qvh8lsygb5gb77i2fqwjzz8jdjkxlyzynp3wpkcjp7";
>        }
>        else
>        fetchurl {
>          url = "https://123.github.com/${pname}/${pname}/releases/download/v${version}/macos.tar.gz";

```suggestion
        url = "https://github.com/${pname}/${pname}/releases/download/v${version}/macos.tar.gz";
```
this is broken please change it to the above so it works again.
