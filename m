From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Thu, 06 Jul 2023 17:11:37 +0000
Message-ID: <241741.rc1254711205@nixpkgs.nixlore.dev>
In-Reply-To: <241741.rc1253719942@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev> <241741.rc1253719942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1254711205
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/zig-packages.nix b/pkgs/top-level/zig-packages.nix
> @@ -0,0 +1,10 @@
> +{ lib, pkgs, stdenv, newScope, zig, fetchFromGitHub, buildPackages }:
> +
> +lib.makeScope newScope (self:

If zig will have a package manger then I don't see the point in adding packages to nixpkgs, so I will remove zigpackages
