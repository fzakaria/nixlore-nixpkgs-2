From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ocamlPackages.dune:_rename_as_dune=5F1_and_disa?= =?utf-8?q?ble_for_OCaml_=E2=89=A5_4.12?=
Date: Fri, 26 Feb 2021 19:08:53 +0000
Message-ID: <114478.c786839013@nixpkgs.nixlore.dev>
In-Reply-To: <114478@nixpkgs.nixlore.dev>
References: <114478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114478#issuecomment-786839013
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I've been running dune_2 exclusively in my overlays and, apart from packages that still have `jbuild` files, most failing packages can be fixed by adding `dune-configurator` to `buildInputs`.
