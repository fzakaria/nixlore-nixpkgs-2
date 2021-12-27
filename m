From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo: init at 0.6
Date: Mon, 27 Dec 2021 15:24:14 +0000
Message-ID: <150981.rc775544965@nixpkgs.nixlore.dev>
In-Reply-To: <150981.rc775285376@nixpkgs.nixlore.dev>
References: <150981@nixpkgs.nixlore.dev> <150981.rc775285376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150981#discussion_r775544965
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/neo/default.nix b/pkgs/applications/misc/neo/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, stdenv, fetchurl, ncurses }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "neo";
> +  version = "0.6";
> +
> +  src = fetchurl {

Using release tarballs is fine and common practice
