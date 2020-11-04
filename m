From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coconut: init at 1.4.3
Date: Wed, 04 Nov 2020 04:34:36 +0000
Message-ID: <102675.rc517092514@nixpkgs.nixlore.dev>
In-Reply-To: <102675@nixpkgs.nixlore.dev>
References: <102675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102675#discussion_r517092514
X-GitHub-Login: jonringer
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

this should be a separate commit, as it's a different package addition
```
python3Packages.cpyparsing: init at 2.4.5.0.1.1
```
