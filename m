From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Python fbprophet
Date: Sun, 28 Jun 2020 04:47:48 +0000
Message-ID: <91701.rc446599790@nixpkgs.nixlore.dev>
In-Reply-To: <91701.patch.f518506ae413@nixpkgs.nixlore.dev>
References: <91701@nixpkgs.nixlore.dev> <91701.patch.f518506ae413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91701#discussion_r446599790
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pystan/default.nix b/pkgs/development/python-modules/pystan/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0f5hbv9dhsx3b5yn5kpq5pwi1kxzmg4mdbrndyz2p8hdpj6sv2zs";
> +  };
> +
> +  buildInputs = [ numpy cython ];
> +  propagatedBuildInputs = [ ];

```suggestion
  nativeBuildInputs = [ cython ];
  propagatedBuildInputs = [ numpy ];
```
