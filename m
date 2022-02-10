From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-parser: fix build on armv7l-linux
Date: Thu, 10 Feb 2022 01:54:48 +0000
Message-ID: <158419.rc803237971@nixpkgs.nixlore.dev>
In-Reply-To: <158419.patch.7a9b09b2a5ee@nixpkgs.nixlore.dev>
References: <158419@nixpkgs.nixlore.dev> <158419.patch.7a9b09b2a5ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158419#discussion_r803237971
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/http-parser/default.nix b/pkgs/development/libraries/http-parser/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchFromGitHub }:
> +{ lib, stdenv, fetchFromGitHub, fetchpatch}:

Missing space before `}`.
