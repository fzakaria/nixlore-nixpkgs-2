From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_intel-graphics-compiler:_deprecate_phases_and_r?= =?utf-8?q?eplace_it_with_runComm=E2=80=A6?=
Date: Sun, 08 Aug 2021 21:55:30 +0000
Message-ID: <133191.rc684834246@nixpkgs.nixlore.dev>
In-Reply-To: <133191.rc684833815@nixpkgs.nixlore.dev>
References: <133191@nixpkgs.nixlore.dev> <133191.rc684833815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133191#discussion_r684834246
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/intel-graphics-compiler/default.nix b/pkgs/development/compilers/intel-graphics-compiler/default.nix
> @@ -1,6 +1,8 @@
> -{ lib, stdenv
> +{ lib
> +, stdenv
>  , fetchFromGitHub
>  , cmake
> +, runCommandLocal
>  , pkg-config

was there before, but is now removed
