From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clojure: 1.10.1.763 -> 1.10.2.774
Date: Fri, 12 Feb 2021 17:39:13 +0000
Message-ID: <112925.c778338600@nixpkgs.nixlore.dev>
In-Reply-To: <112925@nixpkgs.nixlore.dev>
References: <112925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112925#issuecomment-778338600
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112925` at b2ae24ca run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- clojure <https://gist.github.com/186fcfa0c42a7d0c8a28a2a6fee7e6c5>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/interpreters/clojure/default.nix:19:3:
```
   |
19 |   installPhase =
   |   ^
```
