From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/systems: add UEFI systems for i686, aarch64, x86_64 as examples
Date: Sat, 15 Apr 2023 15:57:32 +0000
Message-ID: <226145.rc1167572754@nixpkgs.nixlore.dev>
In-Reply-To: <226145.patch.de884df79fdf@nixpkgs.nixlore.dev>
References: <226145@nixpkgs.nixlore.dev> <226145.patch.de884df79fdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226145#discussion_r1167572754
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lanzaboote/default.nix b/pkgs/tools/misc/lanzaboote/default.nix
> @@ -0,0 +1,31 @@
> +{ rustPlatform, stdenv, fetchFromGitHub, lib, breakpointHook }: rustPlatform.buildRustPackage {

breakpointHook
