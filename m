From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upx: disable blanket -Werror (fix gcc-11 build)
Date: Wed, 22 Sep 2021 09:14:26 +0000
Message-ID: <138920.c924738559@nixpkgs.nixlore.dev>
In-Reply-To: <138920@nixpkgs.nixlore.dev>
References: <138920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138920#issuecomment-924738559
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138920` at eb49b17a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- teensyduino <https://gist.github.com/2e34b0a7b1b7bcad7744948ae7a56fd7>

  4 packages built successfully:

- hdl-dump
- libtcod
- upx
- vlang

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 138920` at eb49b17a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- brogue
- hdl-dump
- libtcod
- retdec
- retdec-full
- teensyduino
- upx
- vlang
