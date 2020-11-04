From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coconut: init at 1.4.3
Date: Wed, 04 Nov 2020 00:42:31 +0000
Message-ID: <102675.rc517036096@nixpkgs.nixlore.dev>
In-Reply-To: <102675.rc517034677@nixpkgs.nixlore.dev>
References: <102675@nixpkgs.nixlore.dev> <102675.rc517034677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102675#discussion_r517036096
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cPyparsing/default.nix b/pkgs/development/python-modules/cPyparsing/default.nix
> @@ -0,0 +1,20 @@
> +{lib, buildPythonPackage, fetchPypi, cython}:
> +
> +buildPythonPackage rec {
> +  pname = "cPyparsing";
> +  version = "2.4.5.0.1.1";

Dunno, that is how it is in upstream.
