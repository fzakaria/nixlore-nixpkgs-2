From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sphinxcontrib-bayesnet: init at 0.1
Date: Fri, 19 Mar 2021 15:55:28 +0000
Message-ID: <116934.c802934561@nixpkgs.nixlore.dev>
In-Reply-To: <116934@nixpkgs.nixlore.dev>
References: <116934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116934#issuecomment-802934561
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116934` at 8cdce361 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.sphinxcontrib-bayesnet <https://gist.github.com/badf4c5d22344ac74c1042c10a2535e0>
- python39Packages.sphinxcontrib-bayesnet <https://gist.github.com/6a098644f720e304972982936051676b>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/sphinxcontrib-bayesnet/default.nix:21:5:
```
   |
21 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 116934` at 8cdce361 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.sphinxcontrib-bayesnet <https://gist.github.com/0fdb28b5c205da6096652816ae93e347>
- python39Packages.sphinxcontrib-bayesnet <https://gist.github.com/5d5a64e7f8915b1e48f67a71d3354c32>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/sphinxcontrib-bayesnet/default.nix:21:5:
```
   |
21 |     license = licenses.gpl3;
   |     ^
```
