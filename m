From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyrus: init at 3.4.3
Date: Tue, 29 Aug 2023 22:40:11 +0000
Message-ID: <170919.rc1309418928@nixpkgs.nixlore.dev>
In-Reply-To: <170919.patch.4fab29665b72@nixpkgs.nixlore.dev>
References: <170919@nixpkgs.nixlore.dev> <170919.patch.4fab29665b72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170919#discussion_r1309418928
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wslay/default.nix b/pkgs/development/libraries/wslay/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, lib, fetchurl, cunit }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "wslay";
> +  version = "1.1.1";
> +
> +  src = fetchurl {

Why not `fetchFromGitHub`?
