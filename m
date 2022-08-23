From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocaml-vdom: init at 0.2
Date: Tue, 23 Aug 2022 17:18:36 +0000
Message-ID: <187622.c1224385117@nixpkgs.nixlore.dev>
In-Reply-To: <187622@nixpkgs.nixlore.dev>
References: <187622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187622#issuecomment-1224385117
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2\. While testing the derivation, dune could find the library only with `ocaml-vdom` (https://github.com/jayesh-bhoot/ocaml-vdom-nix-derivation-demo/blob/main/dune). Interestingly, the examples in their own github repo (https://github.com/LexiFi/ocaml-vdom/blob/master/examples/demo/dune) uses just `vdom`. I couldn't figure out why, except that the `dune` files for those examples may be outdated?

yes, it looks like they changed the library name https://github.com/LexiFi/ocaml-vdom/commit/948bcae4ac922e3260f1aee956063f1727dc441d
