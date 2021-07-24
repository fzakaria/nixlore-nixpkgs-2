From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfsTools: 4.4 -> 4.5
Date: Sat, 24 Jul 2021 19:47:08 +0000
Message-ID: <131309.c886103273@nixpkgs.nixlore.dev>
In-Reply-To: <131309@nixpkgs.nixlore.dev>
References: <131309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131309#issuecomment-886103273
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131309` at f2356e8d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- spotifywm

  2 packages failed to build:

- python38Packages.binwalk-full <https://gist.github.com/26bd77277be3b466e990d410bf77ea8d>
- python39Packages.binwalk-full <https://gist.github.com/d4c4837147d438dca95a198604b09130>

  8 packages built successfully:

- appimagekit
- binwalk (python39Packages.binwalk)
- diffoscopeMinimal
- distrobuilder
- lxd
- python38Packages.binwalk
- singularity
- squashfsTools

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
