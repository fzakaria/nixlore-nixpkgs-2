From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldproxy: init at 0.3.2
Date: Sat, 27 May 2023 13:54:18 +0000
Message-ID: <190267.rc1207990446@nixpkgs.nixlore.dev>
In-Reply-To: <190267.patch.faf8f3cc6011@nixpkgs.nixlore.dev>
References: <190267@nixpkgs.nixlore.dev> <190267.patch.faf8f3cc6011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190267#discussion_r1207990446
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/ldproxy/default.nix b/pkgs/development/tools/rust/ldproxy/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, rustPlatform, fetchFromGitHub, pkg-config, udev, stdenv }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "ldproxy";

Why not `embuild`?
