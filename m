From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] taskwarrior: 2.5.2 -> 2.5.3
Date: Wed, 03 Mar 2021 19:10:27 +0000
Message-ID: <113056.c789985319@nixpkgs.nixlore.dev>
In-Reply-To: <113056@nixpkgs.nixlore.dev>
References: <113056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113056#issuecomment-789985319
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113056` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

13 packages built:

- gnomeExtensions.taskwhisperer
- ptask
- python37Packages.bugwarrior
- python37Packages.tasklib
- python37Packages.taskw
- python38Packages.bugwarrior
- python38Packages.tasklib
- python38Packages.taskw
- python39Packages.tasklib
- python39Packages.taskw
- tasknc
- taskwarrior
- vit

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

gnomeExtensions.taskwhisperer:

warning: unused-argument
Unused argument: `gnome3`.
Near pkgs/desktops/gnome-3/extensions/taskwhisperer/default.nix:1:84:
```
  |
1 | { lib, stdenv, substituteAll, fetchFromGitHub, taskwarrior, gettext, runtimeShell, gnome3 }:
  |                                                                                    ^
```
