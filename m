From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure-lsp: 2021.02.13-18.04.19 -> 2021.02.14-19.46.47
Date: Tue, 16 Feb 2021 04:08:42 +0000
Message-ID: <113257.c779567624@nixpkgs.nixlore.dev>
In-Reply-To: <113257@nixpkgs.nixlore.dev>
References: <113257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113257#issuecomment-779567624
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113257` at 7408863c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- clojure-lsp <https://gist.github.com/c1848f0eb926e4886d3820201aad68e0>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/misc/clojure-lsp/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
