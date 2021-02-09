From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: 0.8.0 -> 0.8.1
Date: Tue, 09 Feb 2021 13:51:39 +0000
Message-ID: <112516.c775951787@nixpkgs.nixlore.dev>
In-Reply-To: <112516@nixpkgs.nixlore.dev>
References: <112516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112516#issuecomment-775951787
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112516` at 44f1a10a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built:

- hydra-unstable <https://gist.github.com/09692b8af8e5535d31d89f18d7ce93c0>
- lowdown <https://gist.github.com/cf55c7c8d5dcadaf7dc46de19ce04157>
- nix-update <https://gist.github.com/a5d3cd82f97755c37b992a7ccda6af13>
- nixFlakes <https://gist.github.com/e8d6a0fa8038d07d5457e759a298f827> (nixUnstable)
- nixpkgs-review <https://gist.github.com/8b29f4b43932f9ec9f3e858e1d7a1e92>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/tools/typesetting/lowdown/default.nix:17:3:
```
   |
17 |   configurePhase = ''
   |   ^
```
