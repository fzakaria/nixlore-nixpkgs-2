From: "kvark" <kvark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Register moz-phab package and dependencies
Date: Fri, 19 Nov 2021 14:53:49 +0000
Message-ID: <146430.rc753260790@nixpkgs.nixlore.dev>
In-Reply-To: <146430.rc752458088@nixpkgs.nixlore.dev>
References: <146430@nixpkgs.nixlore.dev> <146430.rc752458088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146430#discussion_r753260790
X-GitHub-Login: kvark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-hglib/default.nix b/pkgs/development/python-modules/python-hglib/default.nix
> @@ -0,0 +1,29 @@
> +{ lib
> +, python3Packages
> +}:
> +
> +python3Packages.buildPythonPackage rec {

Interesting! This is used in 32 python packages in total. Should we file an issue to fix those as well?
