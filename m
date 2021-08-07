From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] add libbf, mpdecimal; use packaged libbf for haskellPackages.libbf
Date: Sat, 07 Aug 2021 13:43:53 +0000
Message-ID: <133016.c894656878@nixpkgs.nixlore.dev>
In-Reply-To: <133016@nixpkgs.nixlore.dev>
References: <133016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133016#issuecomment-894656878
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133016` at 5f1c1879 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built successfully:

- echidna
- haskellPackages.crackNum
- haskellPackages.hevm
- haskellPackages.libBF
- haskellPackages.linearEqSolver
- haskellPackages.sbv
- haskellPackages.verifiable-expressions
- libbf
- mpdecimal

--------

Result of `nixpkgs-review pr 133016` at 5f1c1879 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- echidna
- haskellPackages.hevm

  1 package failed to build:

- haskellPackages.libBF <https://gist.github.com/36dd57f01220be08c1cfb8b38210a8e6>

  2 packages built successfully:

- libbf
- mpdecimal

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
