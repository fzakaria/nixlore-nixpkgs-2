From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pyelftools: fix aarch64 build
Date: Mon, 05 Apr 2021 13:13:46 +0000
Message-ID: <118593.c813386322@nixpkgs.nixlore.dev>
In-Reply-To: <118593@nixpkgs.nixlore.dev>
References: <118593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118593#issuecomment-813386322
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118593` at 660f1851 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- pwndbg <https://gist.github.com/943e46bccbe3b2ce258a15768f16ed6b>
- pwntools <https://gist.github.com/c1d3b72d92a33cf429ab657dc96c6dac> (python38Packages.pwntools)
- python38Packages.manticore <https://gist.github.com/abef20f35f5d49d6925b12d9956998df>
- python39Packages.manticore <https://gist.github.com/653b88e8bfc80ca2ce64008b3b7b0982>
- python39Packages.pwntools <https://gist.github.com/669749417d0842003bedee8a99cfe499>

  2 packages built successfully:

- python38Packages.pyelftools
- python39Packages.pyelftools

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
