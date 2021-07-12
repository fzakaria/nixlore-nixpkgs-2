From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocamlPackages.bls12-381
Date: Mon, 12 Jul 2021 10:22:19 +0000
Message-ID: <129509.c878159156@nixpkgs.nixlore.dev>
In-Reply-To: <129509@nixpkgs.nixlore.dev>
References: <129509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129509#issuecomment-878159156
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build tezos-rust-lib with different versions of the OCaml compiler, and the results were identical. I suggest to move this out of the `ocamlPackages` set and to install it in a more usual path (`$out/lib`).
