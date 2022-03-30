From: "TheBenCollins" <TheBenCollins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] boost17x: 1.77 -> 1.78
Date: Wed, 30 Mar 2022 17:46:49 +0000
Message-ID: <166445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166445
X-GitHub-Login: TheBenCollins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Added the December 2021 release of Boost, 1.78.0. This PR not only adds a new package, `pkgs.boost178`, but also moves the indirect package `pkgs.boost17x` to point to the new library. This later change is more substantive as there are many other derivations that depend on this meta-package.

###### Things done

- Built on platform(s)
  - [ x ] x86_64-linux
I ran `nix-build -A pkgs.boost178 .` from the local clone of nixpkgs and got a proper result.

I was not able to run `nixpkgs-review` in a reasonable amount of time (was ongoing for many hours) so this check is left undone.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/166445
base-commit: 8459123046dbdb9f03145310c5e36ce6195a7151
