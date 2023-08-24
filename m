From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyxlsb: init at 1.0.10
Date: Thu, 24 Aug 2023 01:21:33 +0000
Message-ID: <247906.rc1303686943@nixpkgs.nixlore.dev>
In-Reply-To: <247906.patch.2be777b47fa5@nixpkgs.nixlore.dev>
References: <247906@nixpkgs.nixlore.dev> <247906.patch.2be777b47fa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247906#discussion_r1303686943
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyxlsb/default.nix b/pkgs/development/python-modules/pyxlsb/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +, buildPythonPackage
> +, fetchPypi
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pyxlsb";
> +  version = "1.0.10";
> +

Per https://github.com/NixOS/nixpkgs/issues/124051, it's not clear what the desired default behavior will be, but there's a desire to add `format = "setuptools";` explicitly.
