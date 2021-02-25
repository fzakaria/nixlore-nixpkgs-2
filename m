From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gitlab: Introduce automatic backups
Date: Thu, 25 Feb 2021 14:03:08 +0000
Message-ID: <114362.c785917616@nixpkgs.nixlore.dev>
In-Reply-To: <114362@nixpkgs.nixlore.dev>
References: <114362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114362#issuecomment-785917616
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114362` at 75ccd36d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- gitlab <https://gist.github.com/1748c8be440c15de0f0399ae7cfbd949>
- gitlab-ee <https://gist.github.com/25567ecfb61f0ac2e864d1613ee39c2b>

  5 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/version-management/gitlab/default.nix:121:15:
```
    |
121 |   patches = [ ./remove-hardcoded-locations.patch ];
    |               ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/version-management/gitlab/default.nix:28:23:
```
   |
28 |           patches = [ ./fix-grpc-ar.patch ];
   |                       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/version-management/gitlab/default.nix:149:3:
```
    |
149 |   buildPhase = ''
    |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/version-management/gitlab/default.nix:155:3:
```
    |
155 |   installPhase = ''
    |   ^
```
- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/applications/version-management/gitlab/default.nix:1:16:
```
  |
1 | { stdenv, lib, fetchurl, fetchFromGitLab, bundlerEnv
  |                ^
```
--------

Result of `nixpkgs-review pr 114362` at 75ccd36d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- gitlab <https://gist.github.com/f5187947d127c6223761bef96d5a503c>
- gitlab-ee <https://gist.github.com/efa2717832b69a39b6f663f2779315da>

  5 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/version-management/gitlab/default.nix:121:15:
```
    |
121 |   patches = [ ./remove-hardcoded-locations.patch ];
    |               ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/version-management/gitlab/default.nix:28:23:
```
   |
28 |           patches = [ ./fix-grpc-ar.patch ];
   |                       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/version-management/gitlab/default.nix:149:3:
```
    |
149 |   buildPhase = ''
    |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/version-management/gitlab/default.nix:155:3:
```
    |
155 |   installPhase = ''
    |   ^
```
- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/applications/version-management/gitlab/default.nix:1:16:
```
  |
1 | { stdenv, lib, fetchurl, fetchFromGitLab, bundlerEnv
  |                ^
```
