From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qcoro: init at 0.3.0
Date: Wed, 13 Oct 2021 22:21:26 +0000
Message-ID: <141581.c942764158@nixpkgs.nixlore.dev>
In-Reply-To: <141581@nixpkgs.nixlore.dev>
References: <141581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141581#issuecomment-942764158
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 141581` at 4775bfd2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- qcoro <https://gist.github.com/31f093c8d409e15eac459989640f5f0d> (libsForQt5.qcoro)
- libsForQt512.qcoro <https://gist.github.com/348931ff1dfc1151a2043acfc9f8223f>
- libsForQt514.qcoro <https://gist.github.com/a2e3f22649bd9a5215b6e5914aa792e5>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 141581` at 4775bfd2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- qcoro (libsForQt5.qcoro)
- libsForQt512.qcoro
- libsForQt514.qcoro
