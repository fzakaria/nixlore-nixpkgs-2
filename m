From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crcpp: 1.0.1.0 -> 1.1.0.0
Date: Fri, 19 Mar 2021 14:26:24 +0000
Message-ID: <116842.c802872039@nixpkgs.nixlore.dev>
In-Reply-To: <116842@nixpkgs.nixlore.dev>
References: <116842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116842#issuecomment-802872039
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116842` at 4877b084 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- crcpp <https://gist.github.com/5b8d390af7c87f43a48448f1027e58b6>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/crcpp/default.nix:18:3:
```
   |
18 |   installPhase = ''
   |   ^
```
