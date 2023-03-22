From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jupyterthemes: init at 0.20.0
Date: Wed, 22 Mar 2023 01:14:45 +0000
Message-ID: <217441.rc1144132296@nixpkgs.nixlore.dev>
In-Reply-To: <217441.patch.aa3072f20ebf@nixpkgs.nixlore.dev>
References: <217441@nixpkgs.nixlore.dev> <217441.patch.aa3072f20ebf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217441#discussion_r1144132296
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyterthemes/default.nix b/pkgs/development/python-modules/jupyterthemes/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    matplotlib
> +    jupyter-core
> +    lesscpy
> +    notebook
> +  ];
> +

```suggestion

  pythonImportsCheck = [ "jupyterthemes" ];

```

Another `pythonImportsCheck` here, if it makes sense
