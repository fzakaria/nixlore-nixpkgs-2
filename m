From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure-lsp: 2021.02.05-15.32.53 -> 2021.02.07-22.51.26
Date: Tue, 09 Feb 2021 08:20:57 +0000
Message-ID: <112484.c775757428@nixpkgs.nixlore.dev>
In-Reply-To: <112484@nixpkgs.nixlore.dev>
References: <112484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112484#issuecomment-775757428
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112484` at 7b5cff3d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- clojure-lsp <https://gist.github.com/3c220c25a7b238abeadd7934877d249e>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/misc/clojure-lsp/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
