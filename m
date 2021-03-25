From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-unstable] WIP: python3Packages.jupyterlab-widgets: init
Date: Thu, 25 Mar 2021 06:42:27 +0000
Message-ID: <117506.rc601104893@nixpkgs.nixlore.dev>
In-Reply-To: <117506.rc600964427@nixpkgs.nixlore.dev>
References: <117506@nixpkgs.nixlore.dev> <117506.rc600964427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117506#discussion_r601104893
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyterlab-widgets/default.nix b/pkgs/development/python-modules/jupyterlab-widgets/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    jupyter-packaging
> +  ];
> +
> +  setupPyBuildFlags = "--skip-npm ";
> +
> +  propagatedBuildInputs = [ ];

I fully expect to add some dependencies, just could never get to the point where it tries to do it.
