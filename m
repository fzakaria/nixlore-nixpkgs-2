From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.mergedeep: 1.3.1 -> 1.3.4
Date: Thu, 11 Feb 2021 09:08:14 +0000
Message-ID: <112736.c777296478@nixpkgs.nixlore.dev>
In-Reply-To: <112736@nixpkgs.nixlore.dev>
References: <112736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112736#issuecomment-777296478
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112736` at 3665e18e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built:

- datasette <https://gist.github.com/4631c59ad95540e1cbe526fadee3b2e6> (python38Packages.datasette)
- python37Packages.datasette <https://gist.github.com/dc1b612e02e8a705655ed3e0b74f7edb>
- python37Packages.mergedeep <https://gist.github.com/0aa5fd9b4eed645cca40cd3c4e10f946>
- python38Packages.mergedeep <https://gist.github.com/8c2a85db94973b185b7f673a83354d62>
- python39Packages.mergedeep <https://gist.github.com/53a4abe6f4758dd31fd9f512943e9bf7>

  1 suggestion:

- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/mergedeep/default.nix:17:3:
```
   |
17 |   checkPhase = "pytest";
   |   ^
```
