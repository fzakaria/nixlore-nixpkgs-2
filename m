From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-c-common: 0.6.8 -> 0.6.9
Date: Sat, 14 Aug 2021 17:59:16 +0000
Message-ID: <133857.c898937944@nixpkgs.nixlore.dev>
In-Reply-To: <133857@nixpkgs.nixlore.dev>
References: <133857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133857#issuecomment-898937944
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133857` at 4539a275 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- nixui
- ovftool

  5 packages failed to build:

- aws-c-cal <https://gist.github.com/1dfe43835644d25b56616494c84ed2bf>
- aws-c-common <https://gist.github.com/ed045a4a79f8e007e2ae0a34c5b33829>
- aws-c-event-stream <https://gist.github.com/addb6a4e0fe6fe375fc9b702543396b3>
- aws-c-io <https://gist.github.com/a1f70cddf3e82e4e6d7780ecddcb232e>
- aws-checksums <https://gist.github.com/d157aa25800f7f4ef35e4b3ecee6dc00>

  57 packages skipped due to time constraints:

- aws-sdk-cpp
- bundix
- cabal2nix
- cachix
- crate2nix
- dep2nix
- dydisnix
- fusionInventory
- go2nix
- haskellPackages.cabal2nix-unstable
- ...

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
