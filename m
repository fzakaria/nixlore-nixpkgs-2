From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.spacy-legacy: 3.0.5 -> 3.0.8
Date: Tue, 14 Sep 2021 17:22:15 +0000
Message-ID: <137843.c919358225@nixpkgs.nixlore.dev>
In-Reply-To: <137843@nixpkgs.nixlore.dev>
References: <137843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137843#issuecomment-919358225
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137843` at 8bd4fb60 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.textacy
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.textacy

  2 packages built successfully:

- python38Packages.spacy-legacy
- python39Packages.spacy-legacy

  1 suggestion:

- warning: unused-argument

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/spacy/legacy.nix:4:3:
```
  |
4 | , pytestCheckHook
  |   ^
```
--------

Result of `nixpkgs-review pr 137843` at 8bd4fb60 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- python38Packages.spacy <https://gist.github.com/f440c3bf1f9723e933fcc57bc31891d5>
- python38Packages.textacy <https://gist.github.com/24dfc387a0ee323bc32536b7564a0505>
- python39Packages.spacy <https://gist.github.com/71ad3791dc38ba2b6888a24c18c8cf95>
- python39Packages.spacy-transformers <https://gist.github.com/37945e542bb2da385c388623be867205>
- python39Packages.textacy <https://gist.github.com/b77780cbbe399658f3d5dd6b270ff490>

  1 package skipped due to time constraints:

- python38Packages.spacy-transformers

  2 packages built successfully:

- python38Packages.spacy-legacy
- python39Packages.spacy-legacy

  1 suggestion:

- warning: unused-argument

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/spacy/legacy.nix:4:3:
```
  |
4 | , pytestCheckHook
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
