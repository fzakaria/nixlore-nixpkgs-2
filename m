From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mat2: 0.12.1 -> 0.12.2
Date: Thu, 16 Sep 2021 17:00:06 +0000
Message-ID: <138164.c921073535@nixpkgs.nixlore.dev>
In-Reply-To: <138164@nixpkgs.nixlore.dev>
References: <138164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138164#issuecomment-921073535
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138164` at 5988f90d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- mat2 (python39Packages.mat2)
- metadata-cleaner
- python38Packages.mat2

  2 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/mat2/default.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '@mat2@' doesn't match anything in file 'dolphin/mat2.desktop'
Near pkgs/development/python-modules/mat2/default.nix:93:0:
```
   |
93 |     description = "A handy tool to trash your metadata";
   | ^
```
--------

Result of `nixpkgs-review pr 138164` at 5988f90d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- mat2 (python39Packages.mat2)
- metadata-cleaner
- python38Packages.mat2

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '@mat2@' doesn't match anything in file 'dolphin/mat2.desktop'
Near pkgs/development/python-modules/mat2/default.nix:92:0:
```
   |
92 |     description = "A handy tool to trash your metadata";
   | ^
```
