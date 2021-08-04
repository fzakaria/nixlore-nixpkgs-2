From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] glimpse: add graphviz as runtime dependency
Date: Wed, 04 Aug 2021 21:01:11 +0000
Message-ID: <132698.c892970863@nixpkgs.nixlore.dev>
In-Reply-To: <132698@nixpkgs.nixlore.dev>
References: <132698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132698#issuecomment-892970863
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132698` at 839344ee run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- glimpse (glimpsePlugins.gimp)
- glimpsePlugins.gimplensfun

--------

Result of `nixpkgs-review pr 132698` at 839344ee run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- glimpsePlugins.texturize <https://gist.github.com/d6f9b51c5e7166f330c4cd180a43a4ed>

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
