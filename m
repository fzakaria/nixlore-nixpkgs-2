From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] p4est, p4est-sc: init at current prev3-develop tip
Date: Fri, 25 Jun 2021 01:45:18 +0000
Message-ID: <128015.c868129033@nixpkgs.nixlore.dev>
In-Reply-To: <128015@nixpkgs.nixlore.dev>
References: <128015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128015#issuecomment-868129033
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128015` at 2c676e9b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- p4est <https://gist.github.com/c7dff2f59ad224e97ca6bc26874c2e56> (p4est-prev3-develop)
- p4est-dbg <https://gist.github.com/122ef9fa7802d92be309e6343e735b6e> (p4est-dbg-prev3-develop)
- p4est-sc <https://gist.github.com/845f0f320490d71929a8d8c406463964> (p4est-sc-prev3-develop)
- p4est-sc-dbg <https://gist.github.com/1ae9d9207340d90e6d46bd96b30fc0ff> (p4est-sc-dbg-prev3-develop)

  2 suggestions:

- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/libraries/p4est-sc/default.nix:67:16:
```
   |
67 |     homepage = https://www.p4est.org/;
   |                ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/libraries/p4est/default.nix:58:16:
```
   |
58 |     homepage = https://www.p4est.org/;
   |                ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
