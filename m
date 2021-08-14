From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htslib: 1.11 -> 1.13
Date: Sat, 14 Aug 2021 09:59:05 +0000
Message-ID: <133923.c898873562@nixpkgs.nixlore.dev>
In-Reply-To: <133923@nixpkgs.nixlore.dev>
References: <133923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133923#issuecomment-898873562
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133923` at f665e86e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- deeptools
- python38Packages.HTSeq
- python38Packages.cnvkit
- python39Packages.HTSeq
- python39Packages.cnvkit
- truvari

  1 package failed to build:

- samtools <https://gist.github.com/340b5b713bee074ec5ecadb30f0cb8f8>

  4 packages built successfully:

- bcftools
- delly
- htslib
- mosdepth

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
