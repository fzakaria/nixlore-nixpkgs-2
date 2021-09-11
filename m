From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qmk: 0.0.52 -> 1.0.0
Date: Sat, 11 Sep 2021 13:31:50 +0000
Message-ID: <136976.rc706613579@nixpkgs.nixlore.dev>
In-Reply-To: <136976.patch.c59ff4e3c5a7@nixpkgs.nixlore.dev>
References: <136976@nixpkgs.nixlore.dev> <136976.patch.c59ff4e3c5a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136976#discussion_r706613579
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qmk-dotty-dict/default.nix b/pkgs/development/python-modules/qmk-dotty-dict/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-O2EeOTZgv6poNcaOlHhLroD+B7hJCXi17KsDoNL8fqI=";
> +  };
> +
> +  nativeBuildInputs = [ setuptools-scm ];
> +
> +  doCheck = false;

Why are tests disabled? Why is there no pythonImportsCheck?
