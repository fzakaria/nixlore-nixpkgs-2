From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-c-common: 0.5.4 -> 0.5.5
Date: Thu, 22 Apr 2021 06:47:59 +0000
Message-ID: <120147.c824586018@nixpkgs.nixlore.dev>
In-Reply-To: <120147@nixpkgs.nixlore.dev>
References: <120147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120147#issuecomment-824586018
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120147` at 3b7b70f4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- nix-exec

  58 packages skipped due to time constraints:

- aws-sdk-cpp
- bundix
- cabal2nix
- cachix
- common-updater-scripts
- crate2nix
- crystal2nix
- dep2nix
- disnix
- disnixos
- ...

  5 packages built successfully:

- aws-c-cal
- aws-c-common
- aws-c-event-stream
- aws-c-io
- aws-checksums

--------

Result of `nixpkgs-review pr 120147` at 3b7b70f4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- nix-exec
- nixui

  5 packages failed to build:

- aws-c-cal <https://gist.github.com/2957d678408e1303d9df524d65e34b2b>
- aws-c-common <https://gist.github.com/cf5a08b8a35b35822f206de2cf94cdc7>
- aws-c-event-stream <https://gist.github.com/26f71764cf7c6c2c4b9309bbd1e80f6b>
- aws-c-io <https://gist.github.com/eca2768cf552a6fc7e3d3dde0db699ab>
- aws-checksums <https://gist.github.com/8f4cb372dcc7cb6655b19abfcffe213a>

  51 packages skipped due to time constraints:

- aws-sdk-cpp
- bundix
- cabal2nix
- cachix
- crate2nix
- dep2nix
- disnix
- disnixos
- dydisnix
- fusionInventory
- ...

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
