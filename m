From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigtool: 0.1.0 -> 0.1.2
Date: Fri, 24 Sep 2021 04:19:37 +0000
Message-ID: <139272.c926330199@nixpkgs.nixlore.dev>
In-Reply-To: <139272@nixpkgs.nixlore.dev>
References: <139272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139272#issuecomment-926330199
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139272` at f341d0b1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- darwin.autoSignDarwinBinariesHook <https://gist.github.com/098b5d384a2d5681e124e71e3fa01302>
- darwin.signingUtils <https://gist.github.com/d9184415f87fff35baa439487bcd89f8>

  2 packages built successfully:

- darwin.postLinkSignHook
- darwin.sigtool

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
