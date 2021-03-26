From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apptools: 4.5.0 -> 5.1.0
Date: Fri, 26 Mar 2021 14:11:13 +0000
Message-ID: <117696.c808250948@nixpkgs.nixlore.dev>
In-Reply-To: <117696@nixpkgs.nixlore.dev>
References: <117696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117696#issuecomment-808250948
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117696` at db6bb6b4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.envisage <https://gist.github.com/e1cf06bdc1d2917239cf849c22e97350>
- python39Packages.envisage <https://gist.github.com/3782c3805e17b4fcc3629704afe38bdd>

  2 packages skipped due to time constraints:

- python38Packages.mayavi
- python39Packages.mayavi

  2 packages built successfully:

- python38Packages.apptools
- python39Packages.apptools

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/apptools/default.nix:1:39:
```
  |
1 | { lib, fetchPypi, buildPythonPackage, fetchpatch
  |                                       ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
