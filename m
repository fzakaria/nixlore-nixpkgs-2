From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.bitarray: 1.8.0 -> 1.8.1
Date: Sat, 27 Mar 2021 02:13:49 +0000
Message-ID: <117744.c808623773@nixpkgs.nixlore.dev>
In-Reply-To: <117744@nixpkgs.nixlore.dev>
References: <117744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117744#issuecomment-808623773
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117744` at d90adf06 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python38Packages.bitarray <https://gist.github.com/ed1797afc6787a131711d4e307e25d38>
- python39Packages.bitarray <https://gist.github.com/2bbf8f6bff1d8cc7aa626f92edb0bd98>
- sacad <https://gist.github.com/a0b18a2461638520a51ba77abf91666f>

  2 packages skipped due to time constraints:

- glasgow (python38Packages.glasgow)
- python39Packages.glasgow

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 117744` at d90adf06 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- glasgow (python38Packages.glasgow)
- python38Packages.bitarray
- python39Packages.bitarray
- python39Packages.glasgow
- sacad
