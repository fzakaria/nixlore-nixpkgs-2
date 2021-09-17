From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.docplex: 2.21.207 -> 2.22.213
Date: Fri, 17 Sep 2021 12:19:27 +0000
Message-ID: <138235.c921752802@nixpkgs.nixlore.dev>
In-Reply-To: <138235@nixpkgs.nixlore.dev>
References: <138235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138235#issuecomment-921752802
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138235` at 7cf69e68 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.docplex
- python39Packages.docplex

--------

Result of `nixpkgs-review pr 138235` at 7cf69e68 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.qiskit <https://gist.github.com/34d351332c62bc71c04a8f847a14f569>
- python38Packages.qiskit-aqua <https://gist.github.com/dd9750d10323bd3548007e57d376be37>
- python39Packages.qiskit <https://gist.github.com/4371ff1e527383723923d67f99f43dff>
- python39Packages.qiskit-aqua <https://gist.github.com/6c1183fa39f81ff565401cf82ba89b1b>

  2 packages built successfully:

- python38Packages.docplex
- python39Packages.docplex

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
