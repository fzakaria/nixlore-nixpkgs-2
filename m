From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.deemix: init at 3.4.1
Date: Tue, 03 Aug 2021 19:59:21 +0000
Message-ID: <132580.rc682060920@nixpkgs.nixlore.dev>
In-Reply-To: <132580.patch.d1ea8a1377e2@nixpkgs.nixlore.dev>
References: <132580@nixpkgs.nixlore.dev> <132580.patch.d1ea8a1377e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132580#discussion_r682060920
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deezer-py/default.nix b/pkgs/development/python-modules/deezer-py/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-EAiGMSLrRsF03FMLkizy3Fm+nAldSTxe9KdXFFep0iQ=";
> +  };
> +
> +  propagatedBuildInputs = [ requests ];
> +
> +  doCheck = false;

```suggestion
  # Project has no tests
  doCheck = false;
```

Please add `pythonImportsCheck`.
