From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-tools: fix clangd
Date: Sun, 13 Jun 2021 19:10:31 +0000
Message-ID: <126757.c860256736@nixpkgs.nixlore.dev>
In-Reply-To: <126757@nixpkgs.nixlore.dev>
References: <126757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126757#issuecomment-860256736
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126757` at 37d81fb8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.tiledb <https://gist.github.com/8e78234dbe0982641bf87aca1d115702>
- python39Packages.tiledb <https://gist.github.com/75b237ca5f4e9d8137eb05aa33a5e31a>

  5 packages built successfully:

- bat-extras.prettybat
- clang-tools
- cloudcompare
- pdal
- tiledb

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 126757` at 37d81fb8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.tiledb <https://gist.github.com/d04528d2af3b6e5ecccefd171ddf577d>
- python39Packages.tiledb <https://gist.github.com/5c2f6335c9402115c8f7ec2e2075c9b0>

  7 packages built successfully:

- bat-extras.prettybat
- clang-tools
- cloudcompare
- google-cloud-cpp
- pdal
- tiledb
- vscode-extensions.ms-vscode.cpptools

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
