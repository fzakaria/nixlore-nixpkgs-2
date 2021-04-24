From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyturbojpeg: 1.4.2 -> 1.4.3
Date: Sat, 24 Apr 2021 08:39:24 +0000
Message-ID: <120499.c826058722@nixpkgs.nixlore.dev>
In-Reply-To: <120499@nixpkgs.nixlore.dev>
References: <120499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120499#issuecomment-826058722
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120499` at a663a7e1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- home-assistant <https://gist.github.com/4b0007cf3b3b627ef71e9e8e36200c96>

  2 packages built successfully:

- python38Packages.pyturbojpeg
- python39Packages.pyturbojpeg

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pyturbojpeg/default.nix:22:5:
```
   |
22 |     (substituteAll {
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120499` at a663a7e1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- home-assistant
- python38Packages.pyturbojpeg
- python39Packages.pyturbojpeg

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pyturbojpeg/default.nix:22:5:
```
   |
22 |     (substituteAll {
   |     ^
```
