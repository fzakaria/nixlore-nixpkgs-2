From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trealla: 1.7.65 -> 1.8.74
Date: Thu, 10 Jun 2021 14:26:19 +0000
Message-ID: <126474.c858669313@nixpkgs.nixlore.dev>
In-Reply-To: <126474@nixpkgs.nixlore.dev>
References: <126474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126474#issuecomment-858669313
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126474` at e29b0036 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- trealla

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/interpreters/trealla/default.nix:31:3:
```
   |
31 |   installPhase = ''
   |   ^
```
