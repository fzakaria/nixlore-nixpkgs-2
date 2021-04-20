From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.vadimcn.vscode-lldb: 1.6.1 -> 1.6.4
Date: Tue, 20 Apr 2021 13:02:09 +0000
Message-ID: <119945.c823255456@nixpkgs.nixlore.dev>
In-Reply-To: <119945@nixpkgs.nixlore.dev>
References: <119945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119945#issuecomment-823255456
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119945` at 0976b4e6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- vscode-extensions.vadimcn.vscode-lldb

  3 suggestions:

- warning: fixup-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/fixup-phase.md>

`fixupPhase` should not be overridden, use `postFixup` instead.

Near pkgs/misc/vscode-extensions/vscode-lldb/default.nix:83:3:
```
   |
83 |   fixupPhase = ''
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/misc/vscode-extensions/vscode-lldb/default.nix:53:15:
```
   |
53 |   patches = [ ./cmake-build-extension-only.patch ];
   |               ^
```
- warning: unused-argument

Unused argument: `jq`.
Near pkgs/misc/vscode-extensions/vscode-lldb/default.nix:1:60:
```
  |
1 | { lib, stdenv, fetchFromGitHub, rustPlatform, makeWrapper, jq, callPackage
  |                                                            ^
```
--------

Result of `nixpkgs-review pr 119945` at 0976b4e6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- vscode-extensions.vadimcn.vscode-lldb

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/misc/vscode-extensions/vscode-lldb/default.nix:53:15:
```
   |
53 |   patches = [ ./cmake-build-extension-only.patch ];
   |               ^
```
- warning: fixup-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/fixup-phase.md>

`fixupPhase` should not be overridden, use `postFixup` instead.

Near pkgs/misc/vscode-extensions/vscode-lldb/default.nix:83:3:
```
   |
83 |   fixupPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `jq`.
Near pkgs/misc/vscode-extensions/vscode-lldb/default.nix:1:60:
```
  |
1 | { lib, stdenv, fetchFromGitHub, rustPlatform, makeWrapper, jq, callPackage
  |                                                            ^
```
