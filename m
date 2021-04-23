From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dyndnsc: 0.5.1 -> 0.6.1
Date: Fri, 23 Apr 2021 20:10:44 +0000
Message-ID: <120447.c825893390@nixpkgs.nixlore.dev>
In-Reply-To: <120447@nixpkgs.nixlore.dev>
References: <120447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120447#issuecomment-825893390
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120447` at d320b43f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- dyndnsc
- python38Packages.json-logging
- python38Packages.pytest-console-scripts
- python39Packages.json-logging
- python39Packages.pytest-console-scripts

  2 suggestions:

- warning: unused-argument

Unused argument: `fastapi`.
Near pkgs/development/python-modules/json-logging/default.nix:10:3:
```
   |
10 | , fastapi
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/json-logging/default.nix:26:5:
```
   |
26 |     (fetchpatch {
   |     ^
```
--------

Result of `nixpkgs-review pr 120447` at d320b43f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- dyndnsc
- python38Packages.json-logging
- python38Packages.pytest-console-scripts
- python39Packages.json-logging
- python39Packages.pytest-console-scripts

  2 suggestions:

- warning: unused-argument

Unused argument: `fastapi`.
Near pkgs/development/python-modules/json-logging/default.nix:10:3:
```
   |
10 | , fastapi
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/json-logging/default.nix:26:5:
```
   |
26 |     (fetchpatch {
   |     ^
```
