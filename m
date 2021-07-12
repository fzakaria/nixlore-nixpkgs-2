From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spectacle: add dependencies required to annotate screenshots
Date: Mon, 12 Jul 2021 11:48:27 +0000
Message-ID: <130007.c878212665@nixpkgs.nixlore.dev>
In-Reply-To: <130007@nixpkgs.nixlore.dev>
References: <130007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130007#issuecomment-878212665
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130007` at a3738776 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- libsForQt514.spectacle <https://gist.github.com/a8bc5196dade80cb569f5013724eb2cd>

  1 package skipped due to time constraints:

- libsForQt512.spectacle

  7 packages built successfully:

- libsForQt5.kcolorpicker (libsForQt515.kcolorpicker ,plasma5Packages.kcolorpicker)
- libsForQt5.kimageannotator (libsForQt515.kimageannotator ,plasma5Packages.kimageannotator)
- libsForQt5.spectacle (libsForQt515.spectacle ,plasma5Packages.spectacle)
- libsForQt512.kcolorpicker
- libsForQt512.kimageannotator
- libsForQt514.kcolorpicker
- libsForQt514.kimageannotator

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 130007` at a3738776 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- libsForQt514.spectacle <https://gist.github.com/24c4da0e1932779f1b83935818bfbb2b>

  1 package skipped due to time constraints:

- libsForQt512.spectacle

  7 packages built successfully:

- libsForQt5.kcolorpicker (libsForQt515.kcolorpicker ,plasma5Packages.kcolorpicker)
- libsForQt5.kimageannotator (libsForQt515.kimageannotator ,plasma5Packages.kimageannotator)
- libsForQt5.spectacle (libsForQt515.spectacle ,plasma5Packages.spectacle)
- libsForQt512.kcolorpicker
- libsForQt512.kimageannotator
- libsForQt514.kcolorpicker
- libsForQt514.kimageannotator

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
