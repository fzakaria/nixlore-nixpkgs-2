From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/cinnamon: init
Date: Mon, 05 Sep 2022 09:35:01 +0000
Message-ID: <189824.rc962701929@nixpkgs.nixlore.dev>
In-Reply-To: <189824.rc962699740@nixpkgs.nixlore.dev>
References: <189824@nixpkgs.nixlore.dev> <189824.rc962699740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189824#discussion_r962701929
X-GitHub-Login: bobby285271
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

I will drop 5efc2f82372840cbb3959c7bd856304e6e776bd0 very soon as it breaks the cinnamon test (which is still running and I expect ofborg will fail with timeout) :-) https://github.com/NixOS/nixpkgs/pull/189824#issuecomment-1236741751

For ofborg-eval-lib-tests failure that is #189826
