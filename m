From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bmake: fix build on darwin
Date: Wed, 26 May 2021 14:02:48 +0000
Message-ID: <124497.c848796413@nixpkgs.nixlore.dev>
In-Reply-To: <124497@nixpkgs.nixlore.dev>
References: <124497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124497#issuecomment-848796413
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124497` at f9d5755d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- bmake
- hikari
- kgt
- libfsm

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/tools/build-managers/bmake/default.nix:17:5:
```
   |
17 |     ./bootstrap-fix.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/tools/build-managers/bmake/default.nix:18:5:
```
   |
18 |     ./fix-unexport-env-test.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 124497` at f9d5755d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- bmake
- hikari
- kgt
- libfsm

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/tools/build-managers/bmake/default.nix:17:5:
```
   |
17 |     ./bootstrap-fix.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/tools/build-managers/bmake/default.nix:18:5:
```
   |
18 |     ./fix-unexport-env-test.patch
   |     ^
```
