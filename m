From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libavif: 0.9.1 -> 0.9.2
Date: Fri, 25 Jun 2021 04:53:21 +0000
Message-ID: <128064.c868202605@nixpkgs.nixlore.dev>
In-Reply-To: <128064@nixpkgs.nixlore.dev>
References: <128064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128064#issuecomment-868202605
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128064` at 715bc689 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- libsForQt5.kimageformats <https://gist.github.com/9d6918151790ff7f482a661a73b3116b> (libsForQt515.kimageformats ,plasma5Packages.kimageformats)
- libsForQt512.kimageformats <https://gist.github.com/601e62e9f6ef3b7b57d1b4e0f3f6fa91>
- libsForQt514.kimageformats <https://gist.github.com/e402c7c40d11c09ef13cb5b5746fdb18>
- photoqt <https://gist.github.com/13333e1e9cb5c2bcb3f116cebfeba08e>

  1 package built successfully:

- libavif

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 128064` at 715bc689 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- libsForQt5.kimageformats <https://gist.github.com/e7fc165544883d001d462a2499083e71> (libsForQt515.kimageformats ,plasma5Packages.kimageformats)
- libsForQt512.kimageformats <https://gist.github.com/df3c896f2886feaf6ed30611ca6abef0>
- libsForQt514.kimageformats <https://gist.github.com/efe290af5cb32d8a2a7efcb6d803d957>
- photoqt <https://gist.github.com/504f60c93ac1de5ff5bb63629ee7b808>

  1 package built successfully:

- libavif

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
