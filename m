From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Partially revert "various: cleanup of 'inherit version;'"
Date: Sat, 17 Jul 2021 21:08:46 +0000
Message-ID: <130492.c881960162@nixpkgs.nixlore.dev>
In-Reply-To: <130492@nixpkgs.nixlore.dev>
References: <130492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130492#issuecomment-881960162
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130492` at 0e5cfdb8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built successfully:

- direnv
- edid-generator
- grml-zsh-config
- passExtensions.pass-tomb
- tomb
- zsh
- zsh-autosuggestions
- zsh-powerlevel10k
- zsh-syntax-highlighting
- zthrottle

--------

Result of `nixpkgs-review pr 130492` at 0e5cfdb8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- aliceml <https://gist.github.com/818c9faff7f5ef651abdfd288030dc79>

  13 packages built successfully:

- direnv
- edid-generator
- gitstatus
- grml-zsh-config
- passExtensions.pass-tomb
- timedoctor
- tomb
- vimPlugins.direnv-vim
- zsh
- zsh-autosuggestions
- zsh-powerlevel10k
- zsh-syntax-highlighting
- zthrottle

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
