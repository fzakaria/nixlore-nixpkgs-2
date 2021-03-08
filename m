From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cjdns-tools: init at 21.1
Date: Mon, 08 Mar 2021 23:29:04 +0000
Message-ID: <115459.c793167308@nixpkgs.nixlore.dev>
In-Reply-To: <115459@nixpkgs.nixlore.dev>
References: <115459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115459#issuecomment-793167308
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115459` at 043a5fda run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- cjdns-tools <https://gist.github.com/7661c0e5c8dd24e4decd8943d0b0367e>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/tools/admin/cjdns-tools/default.nix:22:3:
```
   |
22 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/admin/cjdns-tools/default.nix:29:3:
```
   |
29 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 115459` at 043a5fda run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- cjdns-tools <https://gist.github.com/039b0537ae462677e5799eac49b908a3>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/tools/admin/cjdns-tools/default.nix:22:3:
```
   |
22 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/admin/cjdns-tools/default.nix:29:3:
```
   |
29 |   installPhase = ''
   |   ^
```
