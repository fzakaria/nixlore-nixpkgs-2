From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.38.3 -> 0.39.0
Date: Sat, 06 Mar 2021 17:57:21 +0000
Message-ID: <115253.rc588910957@nixpkgs.nixlore.dev>
In-Reply-To: <115253.patch.81189921903f@nixpkgs.nixlore.dev>
References: <115253@nixpkgs.nixlore.dev> <115253.patch.81189921903f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115253#discussion_r588910957
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
> @@ -49,7 +50,7 @@ stdenv.mkDerivation (rec {
>    postUnpack = ''
>      mkdir -p source/build/build_libs/gbenchmark-prefix/src
>      tar -C source/build/build_libs/gbenchmark-prefix/src -zxvf "$ponygbenchmark"
> -    mv source/build/build_libs/gbenchmark-prefix/src/benchmark-1.5.0 \
> +    mv source/build/build_libs/gbenchmark-prefix/src/benchmark-1.5.2 \

that version should be parameterized
