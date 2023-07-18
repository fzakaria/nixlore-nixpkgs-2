From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jupyter extensions
Date: Tue, 18 Jul 2023 22:20:28 +0000
Message-ID: <243220.rc1267353904@nixpkgs.nixlore.dev>
In-Reply-To: <243220.patch.6eb2c2fddb0c@nixpkgs.nixlore.dev>
References: <243220@nixpkgs.nixlore.dev> <243220.patch.6eb2c2fddb0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243220#discussion_r1267353904
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter-nbextensions-configurator/default.nix b/pkgs/development/python-modules/jupyter-nbextensions-configurator/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "jupyter-contrib";
> +    repo = "jupyter_nbextensions_configurator";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-ovKYHATRAC5a5qTMv32ohU2gJd15/fRKXa5HI0zGp/0=";
> +  };
> +
> +  propagatedBuildInputs = [ jupyter-contrib-core ];
> +

https://github.com/Jupyter-contrib/jupyter_nbextensions_configurator/tree/master/tests
