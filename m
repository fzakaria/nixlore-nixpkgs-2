From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure-lsp: 2021.02.10-21.13.12 -> 2021.02.13-18.04.19
Date: Sun, 14 Feb 2021 00:18:09 +0000
Message-ID: <113063.c778697850@nixpkgs.nixlore.dev>
In-Reply-To: <113063@nixpkgs.nixlore.dev>
References: <113063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113063#issuecomment-778697850
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113063` at b6ad8aec run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- clojure-lsp <https://gist.github.com/ab6a1e9d744007346b5013f78f44b9d6>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/misc/clojure-lsp/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
