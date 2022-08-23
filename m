From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocaml-vdom: init at 0.2
Date: Tue, 23 Aug 2022 17:17:34 +0000
Message-ID: <187622.c1224383939@nixpkgs.nixlore.dev>
In-Reply-To: <187622@nixpkgs.nixlore.dev>
References: <187622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187622#issuecomment-1224383939
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * The library's opam listing (https://opam.ocaml.org/packages/ocaml-vdom/) uses the `ocaml-vdom`. Better to be consistent.

OK this is fair, I had missed it.

For your clarification: you could call it `vdom` in nix and `pname = "ocaml-vdom"` so that Dune could find it.
