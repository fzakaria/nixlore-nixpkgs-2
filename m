From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symengine: 0.6.0 -> 0.7.0
Date: Sat, 13 Mar 2021 15:26:53 +0000
Message-ID: <116205.c798509598@nixpkgs.nixlore.dev>
In-Reply-To: <116205@nixpkgs.nixlore.dev>
References: <116205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116205#issuecomment-798509598
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116205` at 0c226d20 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- python38Packages.symengine <https://gist.github.com/285aeb175d543b69067104e5b5e08250>
- python39Packages.symengine <https://gist.github.com/7d9f64113af034b050a9d9d5feeb9f4c>
- symengine <https://gist.github.com/cde52b018a1835ab73daa73796a9ae79>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/libraries/symengine/default.nix:35:3:
```
   |
35 |   checkPhase = ''
   |   ^
```
