From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dune_2: 2.9.1 -> 2.9.2
Date: Mon, 24 Jan 2022 09:47:50 +0000
Message-ID: <156329.c1019908568@nixpkgs.nixlore.dev>
In-Reply-To: <156329@nixpkgs.nixlore.dev>
References: <156329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156329#issuecomment-1019908568
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `ocaml-ng.ocamlPackages_4_02.bigarray-compat`. Please set `minimalOCamlVersion` (to `4.03` at least) for the `bigarray-compat` package.

And similarly for `js_of_ocaml-ocamlbuild` which now requires OCaml ≥ 4.03.
