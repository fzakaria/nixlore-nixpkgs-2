From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] criterion: 2.3.3 -> 2.4.1
Date: Thu, 11 Aug 2022 16:59:17 +0000
Message-ID: <181821.rc943718098@nixpkgs.nixlore.dev>
In-Reply-To: <181821.patch.bff379e9ed90@nixpkgs.nixlore.dev>
References: <181821@nixpkgs.nixlore.dev> <181821.patch.bff379e9ed90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181821#discussion_r943718098
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/criterion/default.nix b/pkgs/development/libraries/criterion/default.nix
> @@ -1,33 +1,41 @@
> -{ lib, stdenv, fetchFromGitHub, boxfort, cmake, libcsptr, pkg-config, gettext
> -, dyncall , nanomsg, python3Packages }:
> +{ lib, stdenv, fetchFromGitHub, boxfort, meson, libcsptr, pkg-config, gettext
> +, cmake, ninja, protobuf, libffi, libgit2, dyncall, nanomsg, nanopbMalloc
> +, python3Packages, git }:

git is not needed
