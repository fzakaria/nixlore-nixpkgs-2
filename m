From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure-lsp: 2021.02.07-22.51.26 -> 2021.02.10-21.13.12
Date: Thu, 11 Feb 2021 14:41:12 +0000
Message-ID: <112778.c777509313@nixpkgs.nixlore.dev>
In-Reply-To: <112778@nixpkgs.nixlore.dev>
References: <112778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112778#issuecomment-777509313
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112778` at e524473f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- clojure-lsp <https://gist.github.com/f8e2b82eb9b249a8b9406246b2d09ad6>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/misc/clojure-lsp/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
