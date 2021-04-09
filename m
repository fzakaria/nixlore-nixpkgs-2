From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] home-assistant: 2021.4.1 -> 2021.4.2
Date: Fri, 09 Apr 2021 23:41:58 +0000
Message-ID: <118943.c817028870@nixpkgs.nixlore.dev>
In-Reply-To: <118943@nixpkgs.nixlore.dev>
References: <118943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118943#issuecomment-817028870
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118943` at 668c5889 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.pykodi <https://gist.github.com/c2b557e9e5409f4b7e963ea700b23647>
- python39Packages.pykodi <https://gist.github.com/4cab77564351566b1ba6222f8ed917a9>

  3 packages built successfully:

- home-assistant
- python38Packages.zha-quirks
- python39Packages.zha-quirks

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 118943` at 3c88beeb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages built successfully:

- home-assistant
- python38Packages.jsonrpc-async
- python38Packages.jsonrpc-base
- python38Packages.jsonrpc-websocket
- python38Packages.pykodi
- python38Packages.zha-quirks
- python39Packages.jsonrpc-async
- python39Packages.jsonrpc-base
- python39Packages.jsonrpc-websocket
- python39Packages.pykodi
- python39Packages.zha-quirks
