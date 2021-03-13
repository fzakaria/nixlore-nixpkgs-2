From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zef: 0.11.4 -> 0.11.5
Date: Sat, 13 Mar 2021 17:54:28 +0000
Message-ID: <116234.c798700730@nixpkgs.nixlore.dev>
In-Reply-To: <116234@nixpkgs.nixlore.dev>
References: <116234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116234#issuecomment-798700730
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116234` at 1ab22af2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- zef <https://gist.github.com/361d36cc381a138a331710d2729cf3a2>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/interpreters/rakudo/zef.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
