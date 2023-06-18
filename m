From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emscripten: 3.1.24 -> 3.1.41, llvmPackages_16: 16.0.1 -> 16.0.6, binaryen: 112 -> 113
Date: Sun, 18 Jun 2023 23:36:44 +0000
Message-ID: <235624.rc1233406844@nixpkgs.nixlore.dev>
In-Reply-To: <235624.rc1233402047@nixpkgs.nixlore.dev>
References: <235624@nixpkgs.nixlore.dev> <235624.rc1233402047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235624#discussion_r1233406844
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/emscripten/default.nix b/pkgs/development/compilers/emscripten/default.nix
> @@ -42,17 +42,7 @@ stdenv.mkDerivation rec {
>    patches = [
>      (substituteAll {
>        src = ./0001-emulate-clang-sysroot-include-logic.patch;
> -      resourceDir = "${llvmEnv}/lib/clang/${llvmPackages.release_version}/";
> -    })
> -    # https://github.com/emscripten-core/emscripten/pull/18219
> -    (fetchpatch {

@SuperSandro2000 sorry for missing! adjusted with 0761348.
