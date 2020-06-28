From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Python fbprophet
Date: Sun, 28 Jun 2020 05:46:02 +0000
Message-ID: <91701.rc446603940@nixpkgs.nixlore.dev>
In-Reply-To: <91701.patch.f518506ae413@nixpkgs.nixlore.dev>
References: <91701@nixpkgs.nixlore.dev> <91701.patch.f518506ae413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91701#discussion_r446603940
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fbprophet/default.nix b/pkgs/development/python-modules/fbprophet/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  propagatedBuildInputs = [ numpy pandas lunar-calendar convertdate holidays pystan cython matplotlib setuptools setuptools-git tqdm cmdstanpy' ];
> +
> +  checkPhase = ''
> +    cd fbprophet/tests/ && ${python.interpreter} -m unittest discover
> +  '';
> +
> +

```suggestion
```
