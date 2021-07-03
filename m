From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babl: 0.1.86 -> 0.1.88
Date: Sat, 03 Jul 2021 05:38:41 +0000
Message-ID: <129063.c873350360@nixpkgs.nixlore.dev>
In-Reply-To: <129063@nixpkgs.nixlore.dev>
References: <129063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129063#issuecomment-873350360
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129063` at 429ba320 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gegl <https://gist.github.com/73122b0fe852956b002aa2f9969888a1>

  9 packages built successfully:

- babl
- gegl_0_4 (gnome.gegl_0_4)
- gimp (gimpPlugins.gimp)
- gimpPlugins.gimplensfun
- gimpPlugins.gmic (glimpsePlugins.gmic)
- glimpse (glimpsePlugins.gimp)
- glimpsePlugins.gimplensfun
- gnome-photos (gnome.gnome-photos)
- haskellPackages.babl

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 129063` at 429ba320 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- gimpPlugins.texturize <https://gist.github.com/76206cede88b2a7f1250b738cc12bfbf>
- glimpsePlugins.texturize <https://gist.github.com/c7fff394d017a49732b738d77b48417e>

  1 package skipped due to time constraints:

- gegl

  27 packages built successfully:

- babl
- gegl_0_4 (gnome.gegl_0_4)
- gimp (gimpPlugins.gimp)
- gimp-with-plugins
- gimpPlugins.exposureBlend
- gimpPlugins.farbfeld
- gimpPlugins.fourier
- gimpPlugins.gap
- gimpPlugins.gimplensfun
- gimpPlugins.gmic (glimpsePlugins.gmic)
- gimpPlugins.lightning
- gimpPlugins.lqrPlugin
- gimpPlugins.resynthesizer
- gimpPlugins.waveletSharpen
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
- gnome-photos (gnome.gnome-photos)
- haskellPackages.babl

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
