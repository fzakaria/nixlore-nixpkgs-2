From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Thu, 06 Jul 2023 15:42:43 +0000
Message-ID: <241741.rc1254620438@nixpkgs.nixlore.dev>
In-Reply-To: <241741.rc1253719942@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev> <241741.rc1253719942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1254620438
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/zig-packages.nix b/pkgs/top-level/zig-packages.nix
> @@ -0,0 +1,10 @@
> +{ lib, pkgs, stdenv, newScope, zig, fetchFromGitHub, buildPackages }:
> +
> +lib.makeScope newScope (self:

How would packaging zig libraries work, would you be able incrementally compile them?

Also, IIRC zig will have a package manager in 0.11
