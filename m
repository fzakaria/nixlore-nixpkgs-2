From: "byrongibson" <byrongibson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package Request: Lean3 and Lean4 theorem prover
Date: Wed, 13 Oct 2021 01:31:26 +0000
Message-ID: <141437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141437
X-GitHub-Login: byrongibson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

[Lean](https://leanprover.github.io/) is a functional programming language and interactive theorem prover.  Currently Nixpkgs provides the older versions, [Lean](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/science/logic/lean/default.nix) and [Lean2](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/science/logic/lean2/default.nix) (broken in 21.11).  It appears the maintainer [requires Python2](https://github.com/NixOS/nixpkgs/commits/master/pkgs/applications/science/logic/lean2/default.nix), and Lean 3 and 4 are Python 3.

The current stable version is Lean3, but it is EoL'd.  All development has moved to Lean4, but it does not have stable release yet and is not backwards compatible with prior versions.

It might be nice to have both Lean3 and Lean4 added to nixpkgs, for more up-to-date experimentation and usage.  Fwiw, it appears Lean4 is being developed on NixOS, given the [default.nix, flake.nix, and shell.nix files in its repo](https://github.com/leanprover/lean4). 

**Metadata**

* homepage URL:  https://leanprover.github.io/
* source URL:  Lean3: https://github.com/leanprover/lean;  Lean4: https://github.com/leanprover/lean4
* license: Apache 2.0 (both versions)
* platforms: unix, linux, darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141437
