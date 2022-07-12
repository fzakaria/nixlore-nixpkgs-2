From: "eigengrau" <eigengrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sgrep: init at 1.94a
Date: Tue, 12 Jul 2022 06:53:30 +0000
Message-ID: <180874.rc918609547@nixpkgs.nixlore.dev>
In-Reply-To: <180874.rc917554738@nixpkgs.nixlore.dev>
References: <180874@nixpkgs.nixlore.dev> <180874.rc917554738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180874#discussion_r918609547
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/sgrep/default.nix b/pkgs/tools/text/sgrep/default.nix
> @@ -0,0 +1,40 @@
> +{ stdenv, fetchurl, runCommand, lib, m4, makeWrapper }:
> +let
> +  sgrep = stdenv.mkDerivation rec {

Never mind, we can just add sgrep to the top-level arguments…
