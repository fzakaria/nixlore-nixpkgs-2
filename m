From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] python3Packages.cssutils: 2.2.0 -> 2.3.0
Date: Sat, 29 May 2021 02:37:44 +0000
Message-ID: <124838.c850755126@nixpkgs.nixlore.dev>
In-Reply-To: <124838@nixpkgs.nixlore.dev>
References: <124838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124838#issuecomment-850755126
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124838` at f419841c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.Nikola <https://gist.github.com/e511e2f10aa3672de1120b84cb9bb477>
- python39Packages.Nikola <https://gist.github.com/943ced4c46f933b8cbb6f8421e9ebfa5>

  15 packages built successfully:

- gnomecast
- python38Packages.cssutils
- python38Packages.premailer
- python38Packages.pycaption
- python38Packages.pygal
- python38Packages.tinycss
- python38Packages.weasyprint
- xml2rfc (python38Packages.xml2rfc)
- python39Packages.cssutils
- python39Packages.premailer
- python39Packages.pycaption
- python39Packages.pygal
- python39Packages.tinycss
- python39Packages.weasyprint
- sourcehut.metasrht

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 124838` at f419841c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.Nikola <https://gist.github.com/6287ce2a9c2de8773c89b55f755cd659>
- python39Packages.Nikola <https://gist.github.com/890117cdf109ad8831837bd294b60a43>

  15 packages built successfully:

- gnomecast
- python38Packages.cssutils
- python38Packages.premailer
- python38Packages.pycaption
- python38Packages.pygal
- python38Packages.tinycss
- python38Packages.weasyprint
- xml2rfc (python38Packages.xml2rfc)
- python39Packages.cssutils
- python39Packages.premailer
- python39Packages.pycaption
- python39Packages.pygal
- python39Packages.tinycss
- python39Packages.weasyprint
- sourcehut.metasrht

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
