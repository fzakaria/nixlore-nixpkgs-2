From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/90] meson: add Rust cross support
Date: Fri, 11 Feb 2022 08:11:00 +0000
Message-ID: <159064.rc804428197@nixpkgs.nixlore.dev>
In-Reply-To: <159064.patch.e7b9e94cc333@nixpkgs.nixlore.dev>
References: <159064@nixpkgs.nixlore.dev> <159064.patch.e7b9e94cc333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159064#discussion_r804428197
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -287,29 +286,6 @@ else let
>        ++ lib.optional (stdenv.buildPlatform.uname.system != null) "-DCMAKE_HOST_SYSTEM_NAME=${stdenv.buildPlatform.uname.system}"
>        ++ lib.optional (stdenv.buildPlatform.uname.processor != null) "-DCMAKE_HOST_SYSTEM_PROCESSOR=${stdenv.buildPlatform.uname.processor}"
>        ++ lib.optional (stdenv.buildPlatform.uname.release != null) "-DCMAKE_HOST_SYSTEM_VERSION=${stdenv.buildPlatform.uname.release}";
> -
> -      mesonFlags = if mesonFlags == null then null else let
> -        # See https://mesonbuild.com/Reference-tables.html#cpu-families

This link seems to have gotten lost.
