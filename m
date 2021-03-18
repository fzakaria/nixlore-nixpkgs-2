From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magnetophonDSP.MBdistortion: fix build
Date: Thu, 18 Mar 2021 21:00:14 +0000
Message-ID: <116763.c802295181@nixpkgs.nixlore.dev>
In-Reply-To: <116763@nixpkgs.nixlore.dev>
References: <116763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116763#issuecomment-802295181
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116763` at 5c3029ea run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- magnetophonDSP.MBdistortion <https://gist.github.com/0419a2cd8c10ec8fc5694c516b04e972>

  4 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/audio/magnetophonDSP/MBdistortion/default.nix:14:5:
```
   |
14 |     (fetchpatch {
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/audio/magnetophonDSP/MBdistortion/default.nix:22:3:
```
   |
22 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/audio/magnetophonDSP/MBdistortion/default.nix:27:3:
```
   |
27 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/magnetophonDSP/MBdistortion/default.nix:37:5:
```
   |
37 |     license = lib.licenses.gpl2;
   |     ^
```
