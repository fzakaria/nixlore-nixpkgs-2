From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trilium: 0.43.4 -> 0.45.10
Date: Tue, 02 Mar 2021 14:38:40 +0000
Message-ID: <114844.c788954977@nixpkgs.nixlore.dev>
In-Reply-To: <114844@nixpkgs.nixlore.dev>
References: <114844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114844#issuecomment-788954977
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114844` at 63b1af7a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- trilium-desktop <https://gist.github.com/eb6cb791063fe23d49b912afadac671e>
- trilium-server <https://gist.github.com/9fe4db4e7a093d5b3d75dc3a8f0429e4>

  4 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/office/trilium/default.nix:98:17:
```
   |
98 |     patches = [ ./0001-Use-console-logger-instead-of-rolling-files.patch ] ;
   |                 ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/office/trilium/default.nix:60:5:
```
   |
60 |     installPhase = ''
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/office/trilium/default.nix:99:5:
```
   |
99 |     installPhase = ''
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/office/trilium/default.nix:17:5:
```
   |
17 |     license = licenses.agpl3;
   |     ^
```
