From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 9.2 -> 9.3
Date: Sun, 04 Apr 2021 02:49:26 +0000
Message-ID: <116365.c812960863@nixpkgs.nixlore.dev>
In-Reply-To: <116365@nixpkgs.nixlore.dev>
References: <116365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116365#issuecomment-812960863
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried to update this patch and a few dependencies, adapting @timokau's Singular update along the way. My changes are at https://github.com/collares/nixpkgs/tree/sage-9.3rc1 :) Feel free to use it as you like.

Currently failing tests:
```
  "src/sage/env.py"
  "src/sage/graphs/strongly_regular_db.pyx"
  "src/sage/interfaces/singular.py"
  "src/sage/libs/singular/function.pyx"
  "src/sage/plot/animate.py"
  "src/sage/plot/plot3d/base.pyx"
  "src/sage/repl/rich_output/backend_ipython.py"
  "src/sage/repl/rich_output/display_manager.py"
  "src/sage/schemes/elliptic_curves/ell_modular_symbols.py"
  "src/sage/schemes/elliptic_curves/ell_rational_field.py"
  "src/sage/symbolic/expression.pyx"
```
