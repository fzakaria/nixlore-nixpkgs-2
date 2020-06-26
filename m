From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.gdown: init at 3.11.1
Date: Fri, 26 Jun 2020 03:04:41 +0000
Message-ID: <91462.rc445944072@nixpkgs.nixlore.dev>
In-Reply-To: <91462.patch.ad2d8de6586d@nixpkgs.nixlore.dev>
References: <91462@nixpkgs.nixlore.dev> <91462.patch.ad2d8de6586d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91462#discussion_r445944072
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gdown/default.nix b/pkgs/development/python-modules/gdown/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1p023812hh7w7d08njjsfn0xzldl4m73yx8p243yb2q49ypjl6nz";
> +  };
> +
> +  propagatedBuildInputs = [ filelock requests tqdm setuptools ];
> +
> +  doCheck = false;
> +

This disables the checkPhase, running the tests is already disabled by overriding the default checkPhase, so you're good
```suggestion
```
