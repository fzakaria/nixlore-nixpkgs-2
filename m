From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/manual/stdenv: improve cmake documentation
Date: Tue, 08 Jun 2021 03:35:42 +0000
Message-ID: <126032.rc647085499@nixpkgs.nixlore.dev>
In-Reply-To: <126032.rc647075395@nixpkgs.nixlore.dev>
References: <126032@nixpkgs.nixlore.dev> <126032.rc647075395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126032#discussion_r647085499
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -1057,7 +1057,55 @@ The `validatePkgConfig` hook validates all pkg-config (`.pc`) files in a package
> [...]
> +##### cmakeFlagsArray
> +
> +Flag array passed to cmake. `cmakeFlagsArray = [ "-DBUILD_SHARED_LIB=ON" "-DENABLE_LTO=ON" ];`
> +
> +::: note
> +::: title
> +Caution with whitespace
> +:::

Nested fenced divs are supported and that is what is implemented to set title. But they need to use the attribute syntax:

https://github.com/jgm/commonmark-hs/blob/master/commonmark-extensions/test/fenced_divs.md
