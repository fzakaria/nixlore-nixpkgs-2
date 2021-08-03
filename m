From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyverilog: init at 1.3.0
Date: Tue, 03 Aug 2021 23:20:38 +0000
Message-ID: <132589.c892229437@nixpkgs.nixlore.dev>
In-Reply-To: <132589@nixpkgs.nixlore.dev>
References: <132589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132589#issuecomment-892229437
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132589` at 0f9d45f4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python38Packages.pyverilog <https://gist.github.com/92bdc25e6b09543121a28360e72f2677>

  1 package built successfully:

- python39Packages.pyverilog

  1 suggestion:

- warning: python-inconsistent-interpreters <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-inconsistent-interpreters.md>

Between buildPythonPackage and propagatedBuildInputs and checkInputs, this derivation seems
to be simultaneously trying to use packages from multiple different Python package sets.
Mixing package sets like this is not supported.

Detected Python packages:

- python3-3.9.6
- python3-3.8.11

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 132589` at b8428d03 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pyverilog
- python39Packages.pyverilog
