From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pdoc3: init at 0.9.1
Date: Fri, 04 Sep 2020 21:03:50 +0000
Message-ID: <97155.rc483843094@nixpkgs.nixlore.dev>
In-Reply-To: <97155.patch.3e28aad1624b@nixpkgs.nixlore.dev>
References: <97155@nixpkgs.nixlore.dev> <97155.patch.3e28aad1624b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97155#discussion_r483843094
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdoc3/default.nix b/pkgs/development/python-modules/pdoc3/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "0.9.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "15482rvpg5r70gippj3nbl58x9plgmgvp0rg4xi4dpdqhma8v171";
> +  };
> +
> +  buildInputs = [ setuptools-git setuptools_scm ];

```suggestion
  nativeBuildInputs = [ setuptools-git setuptools_scm ];
```
