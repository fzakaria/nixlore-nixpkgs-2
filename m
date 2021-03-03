From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commonsLang: 3.11 -> 3.12.0
Date: Wed, 03 Mar 2021 03:44:44 +0000
Message-ID: <114950.c789405385@nixpkgs.nixlore.dev>
In-Reply-To: <114950@nixpkgs.nixlore.dev>
References: <114950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114950#issuecomment-789405385
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114950` at 82a4782b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- commonsLang <https://gist.github.com/d4a2f697aa6d758becbc6b193f281606>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/java/commons/lang/default.nix:12:3:
```
   |
12 |   installPhase = ''
   |   ^
```
