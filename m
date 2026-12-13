From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jrl-cmakemodules: fix typo in strictDeps, fix resulting failing build
Date: Sun, 13 Dec 2026 20:40:33 +0000
Message-ID: <601596.r6322069991@nixpkgs.nixlore.dev>
In-Reply-To: <601596@nixpkgs.nixlore.dev>
References: <601596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601596#pullrequestreview-6322069991
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks !

I've reproduced this, and just to be sure I ran nixpkgs-review:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 601596`
Commit: `d5b0578570921c60b9f2901ff208d3d1d80dfbb4`

---
### `x86_64-linux`

  ✅ 45 packages built:

- jrl-cmakemodules
- proxsuite
- eiquadprog
- example-robot-data
- python313Packages.eigenpy
- coal
- python313Packages.coal
- python313Packages.nanoeigenpy
- pinocchio
- ndcurves
- casadi
- python313Packages.casadi
- python313Packages.proxsuite
- python313Packages.pinocchio
- python313Packages.example-robot-data
- python313Packages.tsid
- python313Packages.ndcurves
- python314Packages.casadi
- python314Packages.eigenpy
- python314Packages.coal
- python314Packages.example-robot-data
- python314Packages.nanoeigenpy
- python314Packages.ndcurves
- crocoddyl
- aligator
- python314Packages.pinocchio
- python314Packages.proxsuite
- mim-solvers
- python314Packages.tsid
- toppra
- tsid
- python313Packages.aerosandbox
- python313Packages.neuralfoil
- qgv
- python314Packages.aerosandbox
- python314Packages.neuralfoil
- python314Packages.qpsolvers
- python313Packages.qpsolvers
- python313Packages.crocoddyl
- python313Packages.aligator
- python314Packages.crocoddyl
- python314Packages.aligator
- python313Packages.mim-solvers
- python314Packages.mim-solvers
- haskellPackages.casadi-bindings-internal

Reviewed-by: nim65s <nim65s@users.noreply.github.com>
