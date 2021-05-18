From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencl-clang: fix darwin build
Date: Tue, 18 May 2021 09:39:58 +0000
Message-ID: <123473.c843019808@nixpkgs.nixlore.dev>
In-Reply-To: <123473@nixpkgs.nixlore.dev>
References: <123473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123473#issuecomment-843019808
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123473` at 5afd15a2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- intel-compute-runtime

  2 packages failed to build:

- intel-graphics-compiler <https://gist.github.com/b18a8842bbbe77eb99082b550f96924b>
- opencl-clang <https://gist.github.com/ec554061d91928aa7da683cc07605df2>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
