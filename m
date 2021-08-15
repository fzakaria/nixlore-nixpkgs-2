From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-c-io: 0.9.1 -> 0.10.5
Date: Sun, 15 Aug 2021 02:22:49 +0000
Message-ID: <133861.c898985225@nixpkgs.nixlore.dev>
In-Reply-To: <133861@nixpkgs.nixlore.dev>
References: <133861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133861#issuecomment-898985225
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133861` at c41b5482 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- nixui
- ovftool

  2 packages failed to build:

- aws-c-event-stream <https://gist.github.com/b4d45ddb9048d63f4e0fbd7293a96ade>
- aws-c-io <https://gist.github.com/ff345415fa4c1209f289531488497678>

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

--------

Result of `nixpkgs-review pr 133861` at c41b5482 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- ovftool

  65 packages skipped due to time constraints:

- aws-sdk-cpp
- bundix
- cabal2nix
- cachix
- common-updater-scripts
- crate2nix
- crystal2nix
- dep2nix
- dydisnix
- fusionInventory
- ...

  2 packages built successfully:

- aws-c-event-stream
- aws-c-io
