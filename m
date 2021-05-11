From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codeql: 2.5.3 -> 2.5.4
Date: Tue, 11 May 2021 02:14:05 +0000
Message-ID: <122520.c837649618@nixpkgs.nixlore.dev>
In-Reply-To: <122520@nixpkgs.nixlore.dev>
References: <122520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122520#issuecomment-837649618
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122520` at 91d477be run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- codeql

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/analysis/codeql/default.nix:42:3:
```
   |
42 |   installPhase = ''
   |   ^
```
