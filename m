From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] viber: 16.1.0.37 -> 21.0.0.1
Date: Tue, 17 Oct 2023 00:35:43 +0000
Message-ID: <260580.rc1361386832@nixpkgs.nixlore.dev>
In-Reply-To: <260580.patch.5fcb710206d0@nixpkgs.nixlore.dev>
References: <260580@nixpkgs.nixlore.dev> <260580.patch.5fcb710206d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260580#discussion_r1361386832
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tslib/package.nix b/pkgs/by-name/ts/tslib/package.nix
> @@ -1,22 +1,21 @@
> -{ lib, fetchzip, stdenv, pkg-config, ... }:
> +{ lib, fetchFromGitHub, stdenv, cmake }:

Squash this.
