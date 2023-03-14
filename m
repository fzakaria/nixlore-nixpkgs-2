From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-ng.ocamlPackages_5_0: add to Hydra
Date: Tue, 14 Mar 2023 22:08:22 +0000
Message-ID: <220894.c1468905753@nixpkgs.nixlore.dev>
In-Reply-To: <220894@nixpkgs.nixlore.dev>
References: <220894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220894#issuecomment-1468905753
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This thread sounds like adding lots of packages built on Hydra just to "ease search". 

Today OCaml packages aren't built simultaneously for OCaml 4 and OCaml 5.
OCaml 5 packages are only manually built locally by maintainers.
OCaml 4 and 5 have significant differences.

> It's four ocaml package sets now if I look right?

It should be only two package sets. Latest of 4.x and 5.x.
