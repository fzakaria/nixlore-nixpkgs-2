From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/manual/stdenv: improve cmake documentation
Date: Wed, 28 Jul 2021 15:20:49 +0000
Message-ID: <126032.rc678406632@nixpkgs.nixlore.dev>
In-Reply-To: <126032.rc676912151@nixpkgs.nixlore.dev>
References: <126032@nixpkgs.nixlore.dev> <126032.rc676912151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126032#discussion_r678406632
X-GitHub-Login: jonringer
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

could also be that the packages that I packaged did `add_tests()` and `enable_testing()`, but do remember that setting `doCheck` caused ctests to run.
