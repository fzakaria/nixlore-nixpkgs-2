From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Wed, 05 Jul 2023 22:32:28 +0000
Message-ID: <241741.rc1253719942@nixpkgs.nixlore.dev>
In-Reply-To: <241741@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1253719942
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/zig-packages.nix b/pkgs/top-level/zig-packages.nix
> @@ -0,0 +1,10 @@
> +{ lib, pkgs, stdenv, newScope, zig, fetchFromGitHub, buildPackages }:
> +
> +lib.makeScope newScope (self:

not sure if this is the best approach, are we planning to package zig libraries? how would that work exactly?
