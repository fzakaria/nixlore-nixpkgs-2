From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poco: propagate buildInputs
Date: Thu, 03 Jun 2021 07:05:44 +0000
Message-ID: <125468.c853628780@nixpkgs.nixlore.dev>
In-Reply-To: <125468@nixpkgs.nixlore.dev>
References: <125468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125468#issuecomment-853628780
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125468` at c7c49f8b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- clickhouse

  1 package failed to build:

- toggldesktop <https://gist.github.com/083530e89411c5ec3c71a317879d0318>

  3 packages built successfully:

- craftos-pc
- poco
- pothos

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 125468` at c7c49f8b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- toggldesktop <https://gist.github.com/09b59c1769660ce06f618426e789f363>

  1 package skipped due to time constraints:

- clickhouse

  4 packages built successfully:

- craftos-pc
- poco
- pothos
- timekeeper

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
