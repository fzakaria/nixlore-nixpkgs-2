From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.9-jupyterlab_server-2.12.0 tests failing
Date: Thu, 14 Jul 2022 16:43:23 +0000
Message-ID: <176525.c1184662309@nixpkgs.nixlore.dev>
In-Reply-To: <176525@nixpkgs.nixlore.dev>
References: <176525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176525#issuecomment-1184662309
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've fixed the build for Darwin, but `nixpkgs-review` shows a bunch of dependent derivations that do not build (for their own reasons I guess):
> 
> ```
> 8 packages failed to build:
> python310Packages.jupyter-server-mathjax python310Packages.jupyterlab-git python310Packages.jupytext python310Packages.nbdime python39Packages.jupyter-server-mathjax python39Packages.jupyterlab-git python39Packages.jupytext python39Packages.nbdime
> 
> 12 packages built:
> python310Packages.jupyter-lsp python310Packages.jupyter_server python310Packages.jupyterlab python310Packages.jupyterlab-lsp python310Packages.jupyterlab_server python310Packages.nbclassic python39Packages.jupyter-lsp python39Packages.jupyter_server python39Packages.jupyterlab python39Packages.jupyterlab-lsp python39Packages.jupyterlab_server python39Packages.nbclassic
> ```

`jupyter-server-mathjax`, `nbdime` and `jupyterlab-git` now all build with #181493.

For `jupytext` I need first #181124.
