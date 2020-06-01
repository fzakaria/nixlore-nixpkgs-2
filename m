From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cde-gtk-theme: init at 1.3
Date: Mon, 01 Jun 2020 11:39:21 +0000
Message-ID: <89163.rc433185710@nixpkgs.nixlore.dev>
In-Reply-To: <89163.rc433183665@nixpkgs.nixlore.dev>
References: <89163@nixpkgs.nixlore.dev> <89163.rc433183665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89163#discussion_r433185710
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/cdetheme/default.nix b/pkgs/data/themes/cdetheme/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchFromGitHub, python2Packages }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "cdetheme";

@romildo Done, thanks!
