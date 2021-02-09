From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] visualvm: 2.0.5 -> 2.0.6
Date: Tue, 09 Feb 2021 18:39:47 +0000
Message-ID: <112547.c776153376@nixpkgs.nixlore.dev>
In-Reply-To: <112547@nixpkgs.nixlore.dev>
References: <112547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112547#issuecomment-776153376
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112547` at ed23a550 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- visualvm <https://gist.github.com/b9b6a7e65975d69e7cedf5f5be321319>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/java/visualvm/default.nix:23:3:
```
   |
23 |   installPhase = ''
   |   ^
```
