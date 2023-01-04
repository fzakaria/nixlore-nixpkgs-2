From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuifimanager: init at 2.3.4
Date: Wed, 04 Jan 2023 13:05:46 +0000
Message-ID: <208023.rc1061463110@nixpkgs.nixlore.dev>
In-Reply-To: <208023.r1235850914@nixpkgs.nixlore.dev>
References: <208023@nixpkgs.nixlore.dev> <208023.r1235850914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208023#discussion_r1061463110
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uni-curses/default.nix b/pkgs/development/python-modules/uni-curses/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, buildPythonPackage, fetchPypi, ncurses, x256, setuptools }:
> +
> +buildPythonPackage rec {
> +  pname = "unicurses";

pname is `unicurses` but attribute path is `uni-curses`, these should match
