From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disfetch: 1.14 -> 1.18
Date: Sun, 28 Feb 2021 11:23:45 +0000
Message-ID: <114636.c787436472@nixpkgs.nixlore.dev>
In-Reply-To: <114636@nixpkgs.nixlore.dev>
References: <114636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114636#issuecomment-787436472
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114636` at 6ff9aeeb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- disfetch <https://gist.github.com/5a7b9d6ef219c801dc3e81b51aed78f9>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/disfetch/default.nix:18:3:
```
   |
18 |   installPhase = ''
   |   ^
```
