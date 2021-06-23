From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: init at 1.7.6
Date: Wed, 23 Jun 2021 12:25:36 +0000
Message-ID: <127880.c866790981@nixpkgs.nixlore.dev>
In-Reply-To: <127880@nixpkgs.nixlore.dev>
References: <127880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127880#issuecomment-866790981
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127880` at b58bdd8b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.pyscf <https://gist.github.com/91a81ef2fbd2ce38e64a2f6d62c62698>
- python39Packages.pyscf <https://gist.github.com/f98606bfcc604bb9c3039864d39df940>

  1 suggestion:

- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/python-modules/pyscf/default.nix:38:16:
```
   |
38 |     homepage = https://pyscf.github.io/;
   |                ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
