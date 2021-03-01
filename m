From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ocamlPackages.dune:_rename_as_dune=5F1_and_disa?= =?utf-8?q?ble_for_OCaml_=E2=89=A5_4.12?=
Date: Mon, 01 Mar 2021 22:57:09 +0000
Message-ID: <114478.c788370561@nixpkgs.nixlore.dev>
In-Reply-To: <114478@nixpkgs.nixlore.dev>
References: <114478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114478#issuecomment-788370561
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dune_2 would have to be the default at least for 4.12, otherwise many packages wouldn't build anymore that support dune2 but don't have useDune2=true set
