From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emscripten: 3.1.10 -> 3.1.14
Date: Thu, 23 Jun 2022 13:22:14 +0000
Message-ID: <178620.rc905015947@nixpkgs.nixlore.dev>
In-Reply-To: <178620.rc904802811@nixpkgs.nixlore.dev>
References: <178620@nixpkgs.nixlore.dev> <178620.rc904802811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178620#discussion_r905015947
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/emscripten/default.nix b/pkgs/development/compilers/emscripten/default.nix
> @@ -39,11 +39,6 @@ stdenv.mkDerivation rec {
>        src = ./0001-emulate-clang-sysroot-include-logic.patch;
>        resourceDir = "${llvmEnv}/lib/clang/${llvmPackages.release_version}/";
>      })
> -    (fetchpatch {

Sorry for missing. Adjusted with latest force push.
