From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python310Packages.jupyterlab: 3.6.3 -> 4.0.3
Date: Tue, 18 Jul 2023 20:54:36 +0000
Message-ID: <244209.r1535891309@nixpkgs.nixlore.dev>
In-Reply-To: <244209@nixpkgs.nixlore.dev>
References: <244209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244209#pullrequestreview-1535891309
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`nixpkgs-review pr 244209` is showing:
```
error: builder for '/nix/store/xw2bzyg84g7jw05gx1cwdp0p6p8ybbdd-python3.10-jupyterlab-lsp-4.2.0.drv' failed with exit code 1;
       last 10 log lines:
       > adding 'jupyterlab_lsp-4.2.0.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/jupyterlab-lsp-4.2.0/dist /build/jupyterlab-lsp-4.2.0
       > Processing ./jupyterlab_lsp-4.2.0-py3-none-any.whl
       > ERROR: Could not find a version that satisfies the requirement jupyterlab<4.0.0a0,>=3.6.0 (from jupyterlab-lsp) (from versions: none)
       > ERROR: No matching distribution found for jupyterlab<4.0.0a0,>=3.6.0
       >
```
edit: jupyterlab-lsp is not yet compatible with 4.0.0: https://github.com/jupyter-lsp/jupyterlab-lsp/blob/master/python_packages/jupyterlab_lsp/setup.cfg#L40, ref https://github.com/jupyter-lsp/jupyterlab-lsp/pull/949
