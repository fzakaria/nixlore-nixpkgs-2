From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-ng.ocamlPackages_5_0: add to Hydra
Date: Sun, 19 Mar 2023 10:13:00 +0000
Message-ID: <220894.c1475189980@nixpkgs.nixlore.dev>
In-Reply-To: <220894@nixpkgs.nixlore.dev>
References: <220894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220894#issuecomment-1475189980
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CODEOWNERS is a misnomer. It's a file for whom wants to be notified and requested reviewed when a certain path is changed. Listed maintainers don't really own the code, nor have any seniority or authority.

Having Hydra builds would be good to have. On my tests here, OCaml ecosystem is very small. A single Python package takes more time building than it. (Unbelievable, right?) So I think, this is feasible. But it is not my decision. Having consensus is necessary before proceeding. And also, vcunat which takes care of infrastructure would have to greenlight.

We should advance only items that have consensus.

Debated items:
* fixing search
* alias to ocaml compiler
* alias to ocaml packages
* new set of hydra packages to be built

On failed consensus this PR has to be broken down into items.

New suggestion for change on alias: Alias should point to the single source of truth, such as on updates a single place has to be changed/updated. [I'll make code suggestion later, when I come back and edit here. But feel free to update it if you wish.]
