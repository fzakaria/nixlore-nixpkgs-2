From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_cmake-language-server:_0.1.2_=E2=86=92_0.1.3?=
Date: Mon, 04 Oct 2021 05:41:18 +0000
Message-ID: <140440.c933159743@nixpkgs.nixlore.dev>
In-Reply-To: <140440@nixpkgs.nixlore.dev>
References: <140440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140440#issuecomment-933159743
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 140440` at 72478046 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- cmake-language-server
- python38Packages.pygls
- python39Packages.pygls

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/tools/cmake-language-server/default.nix:26:5:
```
   |
26 |     ./disable-test-timeouts.patch
   |     ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/tools/cmake-language-server/default.nix:2:3:
```
  |
2 | , stdenv
  |   ^
```
--------

Result of `nixpkgs-review pr 140440` at 7080dc98 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- cmake-language-server
- python38Packages.pygls
- python39Packages.pygls
