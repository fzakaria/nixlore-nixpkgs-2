From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: 1.19.4+k3s2 -> 1.20.4+k3s1
Date: Wed, 24 Feb 2021 08:52:06 +0000
Message-ID: <114215.c784914803@nixpkgs.nixlore.dev>
In-Reply-To: <114215@nixpkgs.nixlore.dev>
References: <114215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114215#issuecomment-784914803
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114215` at 3ccd2123 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- k3s <https://gist.github.com/e62787835cc0c7b2af4e93ce75488ad4>

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/cluster/k3s/default.nix:130:17:
```
    |
130 |     patches = [ ./patches/0002-Add-nixpkgs-patches.patch ];
    |                 ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/cluster/k3s/default.nix:170:17:
```
    |
170 |     patches = [ ./patches/0002-Add-nixpkgs-patches.patch ];
    |                 ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/cluster/k3s/default.nix:258:3:
```
    |
258 |   installPhase = ''
    |   ^
```
--------

Result of `nixpkgs-review pr 114215` at 3ccd2123 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- k3s <https://gist.github.com/6f1110bbdfd84dcfcc9dfc62afc40380>

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/cluster/k3s/default.nix:130:17:
```
    |
130 |     patches = [ ./patches/0002-Add-nixpkgs-patches.patch ];
    |                 ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/cluster/k3s/default.nix:170:17:
```
    |
170 |     patches = [ ./patches/0002-Add-nixpkgs-patches.patch ];
    |                 ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/cluster/k3s/default.nix:258:3:
```
    |
258 |   installPhase = ''
    |   ^
```
