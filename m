From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: 0.8.0 -> 0.8.1
Date: Tue, 09 Feb 2021 13:49:30 +0000
Message-ID: <112516.c775950201@nixpkgs.nixlore.dev>
In-Reply-To: <112516@nixpkgs.nixlore.dev>
References: <112516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112516#issuecomment-775950201
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112516` at 44f1a10a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built:

- hydra-unstable <https://gist.github.com/c23b5fe18e70b244f08b677858e1560d>
- lowdown <https://gist.github.com/33a6e948e568b16f74120e49de938621>
- nix-update <https://gist.github.com/f0d668869e7a4238fa58e1ffe3330519>
- nixFlakes <https://gist.github.com/878fd210a5718d310de75251db9d948e> (nixUnstable)
- nixpkgs-review <https://gist.github.com/190dca4bc5b300a8a03d3215ff4149a2>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/tools/typesetting/lowdown/default.nix:17:3:
```
   |
17 |   configurePhase = ''
   |   ^
```
