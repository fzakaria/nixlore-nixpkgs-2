From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fmt: 9.1.0 -> 10.0.0
Date: Thu, 25 May 2023 08:25:39 +0000
Message-ID: <233330.rc1205172703@nixpkgs.nixlore.dev>
In-Reply-To: <233330.patch.b3b41261d5d0@nixpkgs.nixlore.dev>
References: <233330@nixpkgs.nixlore.dev> <233330.patch.b3b41261d5d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233330#discussion_r1205172703
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
> @@ -1,5 +1,15 @@
> -{ lib, stdenv, fetchFromGitHub, fetchpatch, cmake
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, fetchpatch

Not used.
