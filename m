From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.19.3 -> 0.20.1
Date: Tue, 27 Apr 2021 05:27:15 +0000
Message-ID: <120814.c827322344@nixpkgs.nixlore.dev>
In-Reply-To: <120814@nixpkgs.nixlore.dev>
References: <120814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120814#issuecomment-827322344
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120814` at 35f8033e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kitty

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/terminal-emulators/kitty/default.nix:67:5:
```
   |
67 |     ./fix-paths.patch
   |     ^
```
- warning: unused-argument

Unused argument: `substituteAll`.
Near pkgs/applications/terminal-emulators/kitty/default.nix:1:16:
```
  |
1 | { lib, stdenv, substituteAll, fetchFromGitHub, python3Packages, libunistring,
  |                ^
```
--------

Result of `nixpkgs-review pr 120814` at 35f8033e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kitty

  2 suggestions:

- warning: unused-argument

Unused argument: `substituteAll`.
Near pkgs/applications/terminal-emulators/kitty/default.nix:1:16:
```
  |
1 | { lib, stdenv, substituteAll, fetchFromGitHub, python3Packages, libunistring,
  |                ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/terminal-emulators/kitty/default.nix:67:5:
```
   |
67 |     ./fix-paths.patch
   |     ^
```
