From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] star: 2.7.8a -> 2.7.9a
Date: Wed, 18 Aug 2021 09:43:49 +0000
Message-ID: <134593.c900973801@nixpkgs.nixlore.dev>
In-Reply-To: <134593@nixpkgs.nixlore.dev>
References: <134593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134593#issuecomment-900973801
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134593` at e8bab30f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- star

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'Makefile'
Near pkgs/applications/science/biology/star/default.nix:33:0:
```
   |
33 |     description = "Spliced Transcripts Alignment to a Reference";
   | ^
```
--------

Result of `nixpkgs-review pr 134593` at e8bab30f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- star <https://gist.github.com/a7ea678072c45085af88876cde14840d>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
