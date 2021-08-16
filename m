From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.bids-validator: 1.7.2 -> 1.8.0
Date: Mon, 16 Aug 2021 09:11:38 +0000
Message-ID: <134227.c899353692@nixpkgs.nixlore.dev>
In-Reply-To: <134227@nixpkgs.nixlore.dev>
References: <134227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134227#issuecomment-899353692
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134227` at 47758945 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.nipype <https://gist.github.com/f68cc7cedfedb6163e9655913d72c7e7>
- python38Packages.pybids <https://gist.github.com/f93d0f984012372f59ec9354704e636a>
- python39Packages.nipype <https://gist.github.com/c7f035669726c9ea734eff3c19adb351>
- python39Packages.pybids <https://gist.github.com/0c6f8543616042e7373dc74107658e41>

  2 packages built successfully:

- python38Packages.bids-validator
- python39Packages.bids-validator

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134227` at 47758945 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.nipype <https://gist.github.com/fc6f36f00fd689e01d6cc4d30bfa53ff>
- python38Packages.pybids <https://gist.github.com/85957b939768cee89dcc5b986117404e>
- python39Packages.nipype <https://gist.github.com/95f80610a526907864fce3bc3d7117fc>
- python39Packages.pybids <https://gist.github.com/89c50f17f2f408bd6609f755abbcc7a9>

  2 packages built successfully:

- python38Packages.bids-validator
- python39Packages.bids-validator

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
