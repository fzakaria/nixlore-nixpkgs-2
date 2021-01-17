From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sphinx-autobuild: init at 2020.9.1
Date: Sun, 17 Jan 2021 08:29:38 +0000
Message-ID: <109565.rc559097001@nixpkgs.nixlore.dev>
In-Reply-To: <109565.patch.f11000ea50e2@nixpkgs.nixlore.dev>
References: <109565@nixpkgs.nixlore.dev> <109565.patch.f11000ea50e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109565#discussion_r559097001
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-autobuild/default.nix b/pkgs/development/python-modules/sphinx-autobuild/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1vbaf4vrxahylyp8zrlw5dx1d2faajp926c3pl5i1wlkp1yll62b";
> +  };
> +
> +  # No tests included.
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [ sphinx  livereload ];

```suggestion
  propagatedBuildInputs = [ sphinx  livereload ];

  # No tests included.
  doCheck = false;
  pythonImportsCheck = [ "sphinx_autobuild" ];
```

I can't check the imports name because the repo is no longer there. I think this project might be dead and we maybe don't want to add it to nixpkgs.
