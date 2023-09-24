From: "natto1784" <natto1784@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-tools: add optional support for libcxx
Date: Sun, 24 Sep 2023 11:16:36 +0000
Message-ID: <257060.rc1335163867@nixpkgs.nixlore.dev>
In-Reply-To: <257060.rc1335162680@nixpkgs.nixlore.dev>
References: <257060@nixpkgs.nixlore.dev> <257060.rc1335162680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257060#discussion_r1335163867
X-GitHub-Login: natto1784
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/clang-tools/default.nix b/pkgs/development/tools/clang-tools/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, llvmPackages }:
> +{ lib, stdenv, llvmPackages, cxx ? false }:

yeah, good point!
