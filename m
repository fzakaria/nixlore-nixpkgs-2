From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.pulsectl: 21.5.18 -> 21.9.1
Date: Wed, 08 Sep 2021 19:34:11 +0000
Message-ID: <137118.c915513910@nixpkgs.nixlore.dev>
In-Reply-To: <137118@nixpkgs.nixlore.dev>
References: <137118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137118#issuecomment-915513910
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137118` at a2955cd3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- patray
- python38Packages.pulsectl
- python39Packages.pulsectl
- recapp

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/pulsectl/default.nix:13:5:
```
   |
13 |     (substituteAll {
   |     ^
```
--------

Result of `nixpkgs-review pr 137118` at a2955cd3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- patray
- python38Packages.pulsectl
- python39Packages.pulsectl
- recapp

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/pulsectl/default.nix:13:5:
```
   |
13 |     (substituteAll {
   |     ^
```
