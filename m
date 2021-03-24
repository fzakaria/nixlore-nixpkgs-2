From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helio-workstation: 3.3 -> 3.4
Date: Wed, 24 Mar 2021 10:22:27 +0000
Message-ID: <117453.c805689169@nixpkgs.nixlore.dev>
In-Reply-To: <117453@nixpkgs.nixlore.dev>
References: <117453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117453#issuecomment-805689169
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117453` at c28c61b7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- helio-workstation

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/audio/helio-workstation/default.nix:31:3:
```
   |
31 |   installPhase = ''
   |   ^
```
