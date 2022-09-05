From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/cinnamon: init
Date: Mon, 05 Sep 2022 09:35:51 +0000
Message-ID: <189824.rc962702670@nixpkgs.nixlore.dev>
In-Reply-To: <189824.rc962699740@nixpkgs.nixlore.dev>
References: <189824@nixpkgs.nixlore.dev> <189824.rc962699740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189824#discussion_r962702670
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-common/default.nix b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
> @@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
>        setproctitle
>        pygobject3
>        pycairo
> -      python3.pkgs.xapp # The scope prefix is required
> +      xapp # The scope prefix is required

ah ok
