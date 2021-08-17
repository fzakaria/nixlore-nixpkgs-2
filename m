From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lucenepp: 3.0.7 -> 3.0.8
Date: Tue, 17 Aug 2021 20:24:45 +0000
Message-ID: <134481.c900605922@nixpkgs.nixlore.dev>
In-Reply-To: <134481@nixpkgs.nixlore.dev>
References: <134481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134481#issuecomment-900605922
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134481` at 6c0d2861 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- poedit <https://gist.github.com/c1e8f7366ca7d6074aaef7d71c38454b>

  1 package built successfully:

- lucenepp

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/lucene++/default.nix:27:3:
```
   |
27 |   meta = {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134481` at 6c0d2861 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- lucenepp <https://gist.github.com/ec7157a5102c31da3162dd9c68ccf48e>
- poedit <https://gist.github.com/34f25a9c9cdfd8012a44a456fd4faa53>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
