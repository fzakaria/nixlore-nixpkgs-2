From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcbuild: fix missing library for PlistBuddy
Date: Mon, 29 Mar 2021 21:20:15 +0000
Message-ID: <117967.c809722149@nixpkgs.nixlore.dev>
In-Reply-To: <117967@nixpkgs.nixlore.dev>
References: <117967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117967#issuecomment-809722149
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117967` at b28953e0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- xcbuild <https://gist.github.com/816f70c0edbd3fb6e6e0329d97b49192> (xcodebuild)
- xcodebuild6 <https://gist.github.com/5ed60996bf5918dff3633c7c6a02acc9>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 117967` at 776241d1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- xcbuild <https://gist.github.com/20aee5299f58c2e33535cb0d0d643e86> (xcodebuild)
- xcbuild6Hook <https://gist.github.com/93bead1976be55f05318863bd613489e>
- xcbuildHook <https://gist.github.com/2d29975ce9d4ac15612d77b5c5400b22>
- xcodebuild6 <https://gist.github.com/7ea303b5210b2a8c150060b72e62523c>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
