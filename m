From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocamlPackages.bls12-381
Date: Mon, 12 Jul 2021 07:49:38 +0000
Message-ID: <129509.c878053872@nixpkgs.nixlore.dev>
In-Reply-To: <129509@nixpkgs.nixlore.dev>
References: <129509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129509#issuecomment-878053872
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does `tezos-rust-libs` belong to `ocamlPackages`? I.e., does the version of OCaml used to build it have an impact on the result?

It doesn't use OCaml directly but it is a opam library, I'm not sure what to do to make this better?
