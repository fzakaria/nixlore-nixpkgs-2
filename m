From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.17.598 -> 0.17.606
Date: Wed, 03 Mar 2021 01:19:28 +0000
Message-ID: <114921.c789350548@nixpkgs.nixlore.dev>
In-Reply-To: <114921@nixpkgs.nixlore.dev>
References: <114921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114921#issuecomment-789350548
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114921` at 3b6fe1d6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- jackett <https://gist.github.com/02b0133781ecc4417de95256acf672e3>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/jackett/default.nix:14:3:
```
   |
14 |   installPhase = ''
   |   ^
```
