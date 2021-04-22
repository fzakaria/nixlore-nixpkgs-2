From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dask-glm: add missing build dependency
Date: Thu, 22 Apr 2021 17:01:18 +0000
Message-ID: <120233.c825026366@nixpkgs.nixlore.dev>
In-Reply-To: <120233@nixpkgs.nixlore.dev>
References: <120233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120233#issuecomment-825026366
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120233` at 1c931363 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python38Packages.dask-ml <https://gist.github.com/8ebfdeefc2fdb15c26465bcc48cc3d24>

  2 packages built successfully:

- python38Packages.dask-glm
- python39Packages.dask-glm

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120233` at 1c931363 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python38Packages.dask-ml

  2 packages built successfully:

- python38Packages.dask-glm
- python39Packages.dask-glm
