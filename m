From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python310Packages.jupyterlab: 3.6.3 -> 4.0.3
Date: Sun, 30 Jul 2023 14:46:34 +0000
Message-ID: <244209.r1553654215@nixpkgs.nixlore.dev>
In-Reply-To: <244209@nixpkgs.nixlore.dev>
References: <244209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244209#pullrequestreview-1553654215
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

about jupyter-server:
We can disable `test_regression_is_hidden` for darwin and `test_copy_big_dir` for aarch64-linux.
I built with `doCheck = false` and ran pytest on my local `jupyter_server/` to check the results.

about jupyterlab-lsp:
I don't think jupyterlab-lsp will work with buildPythonApplication, so it will be broken this time.
Migration seems to be in progress.
https://github.com/jupyter-lsp/jupyterlab-lsp/pull/949

Others:
LGTM
