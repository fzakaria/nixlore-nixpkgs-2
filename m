From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] refind: 0.12.0 -> 0.13.0
Date: Tue, 16 Feb 2021 19:01:00 +0000
Message-ID: <113328.c780051171@nixpkgs.nixlore.dev>
In-Reply-To: <113328@nixpkgs.nixlore.dev>
References: <113328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113328#issuecomment-780051171
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113328` at a938807b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- refind <https://gist.github.com/ceb7082d41c7587769f4a784e0576999>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/bootloaders/refind/default.nix:26:5:
```
   |
26 |     ./0001-toolchain.patch
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/bootloaders/refind/default.nix:45:3:
```
   |
45 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 113328` at a938807b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- refind <https://gist.github.com/e61c862e828c1cae8670bcd300785fa2>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/bootloaders/refind/default.nix:26:5:
```
   |
26 |     ./0001-toolchain.patch
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/bootloaders/refind/default.nix:45:3:
```
   |
45 |   installPhase = ''
   |   ^
```
