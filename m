From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/manual/stdenv: improve cmake documentation
Date: Mon, 26 Jul 2021 20:15:23 +0000
Message-ID: <126032.rc676912151@nixpkgs.nixlore.dev>
In-Reply-To: <126032.patch.d0644c2bee4a@nixpkgs.nixlore.dev>
References: <126032@nixpkgs.nixlore.dev> <126032.patch.d0644c2bee4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126032#discussion_r676912151
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -1057,7 +1057,55 @@ The `validatePkgConfig` hook validates all pkg-config (`.pc`) files in a package
> [...]
> +
> +##### dontAddPrefix
> +
> +Avoid setting `-DCMAKE_INSTALL_PREFIX` to `$prefix`.
> +
> +##### doCheck
> +
> +Will run ctest tests when set to true. When set to false, it will avoid building and running tests.

I don't think it's running ctest right now, but that would be cool: #113829
