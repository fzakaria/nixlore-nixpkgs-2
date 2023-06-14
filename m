From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gendef: init at 11.0.1
Date: Wed, 14 Jun 2023 03:53:16 +0000
Message-ID: <237248.rc1228951650@nixpkgs.nixlore.dev>
In-Reply-To: <237248.rc1227670555@nixpkgs.nixlore.dev>
References: <237248@nixpkgs.nixlore.dev> <237248.rc1227670555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237248#discussion_r1228951650
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gendef/default.nix b/pkgs/development/tools/gendef/default.nix
> @@ -0,0 +1,22 @@
> +{ fetchgit, lib, stdenv }:
> +
> +stdenv.mkDerivation rec {

Thank you for teaching me about this pattern, I have updated the PR to include it.
