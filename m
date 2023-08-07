From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python3Packages.glueviz: init at 1.14.1
Date: Mon, 07 Aug 2023 19:26:45 +0000
Message-ID: <208665.rc1286310019@nixpkgs.nixlore.dev>
In-Reply-To: <208665.patch.88b2484e76ff@nixpkgs.nixlore.dev>
References: <208665@nixpkgs.nixlore.dev> <208665.patch.88b2484e76ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208665#discussion_r1286310019
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/echo/default.nix b/pkgs/development/python-modules/echo/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  propagatedBuildInputs = [
> +    qtpy
> +    numpy
> +    pyqt5
> +  ];
> +
> +  SETUPTOOLS_SCM_PRETEND_VERSION = version;
> +  doCheck = false;

```suggestion
  # detail why you disable the checks
  doCheck = false;
```
