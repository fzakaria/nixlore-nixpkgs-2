From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.django-mailman3: 1.3.6 -> 1.3.7
Date: Mon, 13 Sep 2021 06:30:10 +0000
Message-ID: <137614.c917882072@nixpkgs.nixlore.dev>
In-Reply-To: <137614@nixpkgs.nixlore.dev>
References: <137614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137614#issuecomment-917882072
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137614` at a7e82b85 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- mailman-web <https://gist.github.com/7310deb52bff76f90cd3a8306b08e43e> (python39Packages.mailman-web)
- python38Packages.hyperkitty <https://gist.github.com/9b2e784f202e3bc5f0a9d65cf08547c0>
- python38Packages.mailman-web <https://gist.github.com/bb32e759f54c6263f383904897535b3b>
- python39Packages.hyperkitty <https://gist.github.com/a6d6db42ca3dc07b1a68cb3624e32319>

  4 packages built successfully:

- python38Packages.django-mailman3
- python38Packages.postorius
- python39Packages.django-mailman3
- python39Packages.postorius

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 137614` at a7e82b85 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- mailman-web <https://gist.github.com/7b07d67eed842089160935dca88bc6c2> (python39Packages.mailman-web)
- python38Packages.hyperkitty <https://gist.github.com/3f376fe2b9924405f65f961b16aab592>
- python38Packages.mailman-web <https://gist.github.com/d295608a807553eb5d8d14bf0d50a210>
- python39Packages.hyperkitty <https://gist.github.com/92d2cb46d723f1b400ce1f133df764bb>

  4 packages built successfully:

- python38Packages.django-mailman3
- python38Packages.postorius
- python39Packages.django-mailman3
- python39Packages.postorius

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
