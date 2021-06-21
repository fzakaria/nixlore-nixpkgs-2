From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snmpcheck: init at 1.9
Date: Mon, 21 Jun 2021 20:16:32 +0000
Message-ID: <127655.c865316365@nixpkgs.nixlore.dev>
In-Reply-To: <127655@nixpkgs.nixlore.dev>
References: <127655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127655#issuecomment-865316365
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127655` at c7bb4003 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- snmpcheck

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/networking/snmpcheck/default.nix:22:3:
```
   |
22 |   installPhase = ''
   |   ^
```
