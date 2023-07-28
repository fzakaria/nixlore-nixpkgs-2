From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python310Packages.jupyterlab: 3.6.3 -> 4.0.3
Date: Fri, 28 Jul 2023 07:31:18 +0000
Message-ID: <244209.c1655190980@nixpkgs.nixlore.dev>
In-Reply-To: <244209@nixpkgs.nixlore.dev>
References: <244209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244209#issuecomment-1655190980
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> jupyterlab-lsp is not yet compatible with 4.0.0

If that's the only failure I think we should merge anyway.
No other package depends on jupyterlab-lsp. Should it maybe use `buildPythonApplication` and be removed from `python3Packages`?
