From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{pygtrie, betacode}: init
Date: Sat, 24 Oct 2020 19:00:59 +0000
Message-ID: <101255.rc511503336@nixpkgs.nixlore.dev>
In-Reply-To: <101255.patch.55d047fc0e65@nixpkgs.nixlore.dev>
References: <101255@nixpkgs.nixlore.dev> <101255.patch.55d047fc0e65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101255#discussion_r511503336
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygtrie/default.nix b/pkgs/development/python-modules/pygtrie/default.nix
> @@ -0,0 +1,16 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "pygtrie";
> +  version = "2.3";
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "00x7q4p9r75zdnw3a8vd0d0w0i5l28w408g5bsfl787yv6b1h9i8";
> +  };
> +  doCheck = false;

a comment why its disabled (in the code) is helpful.
