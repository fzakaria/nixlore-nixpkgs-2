From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 2.1.15 -> 2.1.40 (fixes #112849) [DRAFT for others to pick up]
Date: Fri, 12 Feb 2021 17:18:58 +0000
Message-ID: <112921.c778326663@nixpkgs.nixlore.dev>
In-Reply-To: <112921@nixpkgs.nixlore.dev>
References: <112921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112921#issuecomment-778326663
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112921` at 9501094a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- ankisyncd <https://gist.github.com/03bc068dbbb5900bd601ea74481154f7>

  2 packages built:

- anki <https://gist.github.com/61fa8ef1f21bc8983346dc7f18146056>
- mnemosyne <https://gist.github.com/c748ec0425c5536ed51e02e2abceaf7b>

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/games/anki/default.nix:7:3:
```
  |
7 | , fetchpatch
  |   ^
```
