From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glimpse: add graphviz as runtime dependency
Date: Wed, 04 Aug 2021 19:40:29 +0000
Message-ID: <132682.c892923248@nixpkgs.nixlore.dev>
In-Reply-To: <132682@nixpkgs.nixlore.dev>
References: <132682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132682#issuecomment-892923248
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132682` at 8d67153d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- glimpse (glimpsePlugins.gimp)
- glimpsePlugins.gimplensfun

--------

Result of `nixpkgs-review pr 132682` at 8d67153d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- glimpsePlugins.texturize <https://gist.github.com/ad82c0b5006f16a156d8a24a26914f54>

  11 packages built successfully:

- glimpse (glimpsePlugins.gimp)
- glimpse-with-plugins
- glimpsePlugins.exposureBlend
- glimpsePlugins.farbfeld
- glimpsePlugins.fourier
- glimpsePlugins.gap
- glimpsePlugins.gimplensfun
- glimpsePlugins.lightning
- glimpsePlugins.lqrPlugin
- glimpsePlugins.resynthesizer
- glimpsePlugins.waveletSharpen

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
