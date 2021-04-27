From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] khal: 0.10.2 -> 0.10.3
Date: Tue, 27 Apr 2021 20:01:16 +0000
Message-ID: <120920.c827890975@nixpkgs.nixlore.dev>
In-Reply-To: <120920@nixpkgs.nixlore.dev>
References: <120920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120920#issuecomment-827890975
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120920` at 7e47f02d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- khal

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/misc/khal/default.nix:13:5:
```
   |
13 |     ./skip-broken-test.patch
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/misc/khal/default.nix:1:31:
```
  |
1 | { lib, stdenv, pkgs, python3, fetchpatch, glibcLocales }:
  |                               ^
```
--------

Result of `nixpkgs-review pr 120920` at 7e47f02d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- khal

  2 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/misc/khal/default.nix:1:31:
```
  |
1 | { lib, stdenv, pkgs, python3, fetchpatch, glibcLocales }:
  |                               ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/misc/khal/default.nix:13:5:
```
   |
13 |     ./skip-broken-test.patch
   |     ^
```
