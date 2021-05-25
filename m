From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpra: Add NVENC support
Date: Tue, 25 May 2021 05:37:59 +0000
Message-ID: <124335.c847549421@nixpkgs.nixlore.dev>
In-Reply-To: <124335@nixpkgs.nixlore.dev>
References: <124335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124335#issuecomment-847549421
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124335` at f7e92497 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- ib-controller <https://gist.github.com/c7208f0eea39c75d30a4e0b58598dfa0>

  3 packages built successfully:

- nv-codec-headers-10
- run-scaled
- xpra

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 124335` at f7e92497 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- ib-controller <https://gist.github.com/4edd8408c3bac462ca373ad93ebadea4>

  1 package skipped due to time constraints:

- xpraWithNvenc

  3 packages built successfully:

- nv-codec-headers-10
- run-scaled
- xpra

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
