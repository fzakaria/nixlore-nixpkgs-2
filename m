From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.smart-open: 5.2.0 -> 5.2.1
Date: Sun, 29 Aug 2021 06:06:44 +0000
Message-ID: <136077.c907735582@nixpkgs.nixlore.dev>
In-Reply-To: <136077@nixpkgs.nixlore.dev>
References: <136077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136077#issuecomment-907735582
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136077` at 059328f4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.textacy
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.textacy

  2 packages failed to build:

- python38Packages.pathy <https://gist.github.com/626b2c3e2fe5c7a4d0ec5a6a99a1e0fa>
- python39Packages.pathy <https://gist.github.com/c4a91ce723a805674a7fddc593b9f862>

  5 packages built successfully:

- python38Packages.gensim
- python38Packages.smart-open
- python39Packages.gensim
- python39Packages.smart-open
- snakemake

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 136077` at 059328f4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- python38Packages.pathy <https://gist.github.com/1d1ce6eb9daa787b2aac71208d53ab0c>
- python38Packages.spacy <https://gist.github.com/c473462bd92218220f8fbe10ba3c0aca>
- python38Packages.spacy-transformers <https://gist.github.com/8fd34abec6176ed9fc88f92d60a189d2>
- python38Packages.textacy <https://gist.github.com/c6827cb48b1e36678db6377aff64f48d>
- python39Packages.pathy <https://gist.github.com/3b7d2f934ea06d73568d6902054a160e>
- python39Packages.spacy <https://gist.github.com/6a046b6422592f8b2890718a66d56479>
- python39Packages.textacy <https://gist.github.com/cedb9463a030723fd03f9e80b197218a>

  1 package skipped due to time constraints:

- python39Packages.spacy-transformers

  5 packages built successfully:

- python38Packages.gensim
- python38Packages.smart-open
- python39Packages.gensim
- python39Packages.smart-open
- snakemake

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
