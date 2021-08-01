From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweethome3d: 6.5.2 -> 6.6
Date: Sun, 01 Aug 2021 14:52:40 +0000
Message-ID: <132308.c890533941@nixpkgs.nixlore.dev>
In-Reply-To: <132308@nixpkgs.nixlore.dev>
References: <132308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132308#issuecomment-890533941
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132308` at ff862676 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- sweethome3d.application
- sweethome3d.furniture-editor
- sweethome3d.textures-editor

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/sweethome3d/editors.nix:77:14:
```
   |
77 |       inherit license;
   |              ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/sweethome3d/editors.nix:62:5:
```
   |
62 |     installPhase = ''
   |     ^
```
--------

Result of `nixpkgs-review pr 132308` at ff862676 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- sweethome3d.application
- sweethome3d.furniture-editor
- sweethome3d.textures-editor
