From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] languagetool: 5.2 -> 5.3
Date: Sun, 25 Apr 2021 13:50:12 +0000
Message-ID: <120598.c826327927@nixpkgs.nixlore.dev>
In-Reply-To: <120598@nixpkgs.nixlore.dev>
References: <120598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120598#issuecomment-826327927
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120598` at 024b4917 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- languagetool
- vimPlugins.lens-vim
- vimPlugins.vim-grammarous

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/text/languagetool/default.nix:14:3:
```
   |
14 |   installPhase = ''
   |   ^
```
