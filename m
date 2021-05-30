From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Fixing Libiio build
Date: Sun, 30 May 2021 13:16:43 +0000
Message-ID: <124951.c850998835@nixpkgs.nixlore.dev>
In-Reply-To: <124951@nixpkgs.nixlore.dev>
References: <124951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124951#issuecomment-850998835
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124951` at e26ad6c6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- libiio
- sdrangel

  3 packages built successfully:

- python38Packages.libiio
- python39Packages.libiio
- urh

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/libiio/default.nix:26:15:
```
   |
26 |   patches = [ ./cmake-fix-libxml2-find-package.patch ];
   |               ^
```
--------

Result of `nixpkgs-review pr 124951` at e26ad6c6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- libiio
- sdrangel

  3 packages built successfully:

- python38Packages.libiio
- python39Packages.libiio
- urh

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/libiio/default.nix:26:15:
```
   |
26 |   patches = [ ./cmake-fix-libxml2-find-package.patch ];
   |               ^
```
