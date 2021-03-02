From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.pglast: 1.14 -> 1.17
Date: Tue, 02 Mar 2021 09:43:24 +0000
Message-ID: <114822.c788772686@nixpkgs.nixlore.dev>
In-Reply-To: <114822@nixpkgs.nixlore.dev>
References: <114822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114822#issuecomment-788772686
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114822` at e1ffe750 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- python37Packages.pglast <https://gist.github.com/5c6936d3d8d62d9be76197d8b91ea4d5>
- python38Packages.pglast <https://gist.github.com/dc094c3f5ad944d49c09f9055ac2226d>
- python39Packages.pglast <https://gist.github.com/5117d427ae5a782e19baa20364f12d48>

  1 suggestion:

- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/pglast/default.nix:27:3:
```
   |
27 |   checkPhase = ''
   |   ^
```
