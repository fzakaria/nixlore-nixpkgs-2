From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_lagrange:_1.12.2_=E2=86=92_1.13.3?=
Date: Wed, 04 May 2022 14:03:09 +0000
Message-ID: <171517.rc864869373@nixpkgs.nixlore.dev>
In-Reply-To: <171517.patch.daace980f693@nixpkgs.nixlore.dev>
References: <171517@nixpkgs.nixlore.dev> <171517.patch.daace980f693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171517#discussion_r864869373
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/the-foundation/default.nix b/pkgs/development/libraries/the-foundation/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, stdenv, fetchFromGitea, cmake, pkg-config
> +, curl, libunistring, openssl, pcre, zlib }:

Curious, not blocking; did `nixpkgs-fmt` approve of this? It looks unusual.
