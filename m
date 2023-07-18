From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jupyter extensions
Date: Tue, 18 Jul 2023 22:19:41 +0000
Message-ID: <243220.rc1267353425@nixpkgs.nixlore.dev>
In-Reply-To: <243220.patch.e4263f5e9ad6@nixpkgs.nixlore.dev>
References: <243220@nixpkgs.nixlore.dev> <243220.patch.e4263f5e9ad6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243220#discussion_r1267353425
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter-contrib-core/default.nix b/pkgs/development/python-modules/jupyter-contrib-core/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-UTtK+aKxBFkqKuHrt1ox8vdHyFz/9HiKFl7U4UQcG88=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    jupyter-core
> +    notebook
> +  ];
> +

We can't run the tests https://github.com/Jupyter-contrib/jupyter_contrib_core/tree/master/tests ?
