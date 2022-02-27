From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.skyfield: init at 1.42
Date: Sun, 27 Feb 2022 22:48:02 +0000
Message-ID: <161918.rc815503168@nixpkgs.nixlore.dev>
In-Reply-To: <161918.patch.b915c914827a@nixpkgs.nixlore.dev>
References: <161918@nixpkgs.nixlore.dev> <161918.patch.b915c914827a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161918#discussion_r815503168
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skyfield/default.nix b/pkgs/development/python-modules/skyfield/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, buildPythonPackage, fetchPypi, certifi, numpy, sgp4, jplephem
> +, pandas, ipython, matplotlib, assay
> +}:

Please apply to the others
```suggestion
}:

```
