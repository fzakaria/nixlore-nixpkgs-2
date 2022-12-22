From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-colout: init at 0.12.0
Date: Thu, 22 Dec 2022 21:47:32 +0000
Message-ID: <197946.rc1055882523@nixpkgs.nixlore.dev>
In-Reply-To: <197946.rc1055642227@nixpkgs.nixlore.dev>
References: <197946@nixpkgs.nixlore.dev> <197946.rc1055642227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197946#discussion_r1055882523
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colout/default.nix b/pkgs/development/python-modules/colout/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, fetchPypi
> +, pygments
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "colout";
> +  version = "0.12.1";
> +  format = "wheel";

PyPI do not have sometimes the records for source, but GitHub seems to have it here: https://github.com/nojhan/colout/blob/master/setup.py
