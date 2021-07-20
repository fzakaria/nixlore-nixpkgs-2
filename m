From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.21.2 -> 1.21.3
Date: Tue, 20 Jul 2021 08:04:40 +0000
Message-ID: <130721.c883187913@nixpkgs.nixlore.dev>
In-Reply-To: <130721@nixpkgs.nixlore.dev>
References: <130721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130721#issuecomment-883187913
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130721` at bf975558 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- kubectl
- kubernetes

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/cluster/kubernetes/default.nix:36:15:
```
   |
36 |   patches = [ ./fixup-addonmanager-lib-path.patch ];
   |               ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/cluster/kubernetes/default.nix:61:3:
```
   |
61 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 130721` at bf975558 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- kubectl
- kubernetes

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/cluster/kubernetes/default.nix:36:15:
```
   |
36 |   patches = [ ./fixup-addonmanager-lib-path.patch ];
   |               ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/cluster/kubernetes/default.nix:61:3:
```
   |
61 |   installPhase = ''
   |   ^
```
