From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fennel: init at 0.9.2
Date: Sun, 11 Jul 2021 11:15:31 +0000
Message-ID: <129874.rc667464918@nixpkgs.nixlore.dev>
In-Reply-To: <129874.patch.93d219c8b640@nixpkgs.nixlore.dev>
References: <129874@nixpkgs.nixlore.dev> <129874.patch.93d219c8b640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129874#discussion_r667464918
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fennel/default.nix b/pkgs/development/compilers/fennel/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, stdenv, fetchurl, installShellFiles, lua }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "fennel";
> +  version = "0.9.2";
> +
> +  src = fetchurl {

Use `fetchFromSourcehut` instead?
