From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pykerberos: 1.2.1 -> 1.2.3.dev0
Date: Fri, 07 May 2021 23:11:14 +0000
Message-ID: <122119.c834850458@nixpkgs.nixlore.dev>
In-Reply-To: <122119@nixpkgs.nixlore.dev>
References: <122119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122119#issuecomment-834850458
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122119` at 0e6309da run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- nagstamon

  2 packages failed to build:

- python38Packages.exchangelib <https://gist.github.com/414482a73966effc0dd194ca9114e512>
- python39Packages.exchangelib <https://gist.github.com/26a884f2eb3d0ceabf352841287e734d>

  8 packages built successfully:

- aws-adfs (python38Packages.aws-adfs)
- python38Packages.jenkinsapi
- python38Packages.pykerberos
- python38Packages.requests-kerberos
- python39Packages.aws-adfs
- python39Packages.jenkinsapi
- python39Packages.pykerberos
- python39Packages.requests-kerberos

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122119` at 0e6309da run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- nagstamon

  2 packages failed to build:

- python38Packages.exchangelib <https://gist.github.com/765ff467564afc9172859dfd54c53d1b>
- python39Packages.exchangelib <https://gist.github.com/4e7c4ea7211a1697c22fc0df6161889f>

  8 packages built successfully:

- aws-adfs (python38Packages.aws-adfs)
- python38Packages.jenkinsapi
- python38Packages.pykerberos
- python38Packages.requests-kerberos
- python39Packages.aws-adfs
- python39Packages.jenkinsapi
- python39Packages.pykerberos
- python39Packages.requests-kerberos

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
