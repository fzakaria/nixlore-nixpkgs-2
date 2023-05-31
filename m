From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_[Backport_release-23.05]_ocamlPackages.benchmar?= =?utf-8?q?k:_1.4_=E2=86=92_1.6?=
Date: Wed, 31 May 2023 12:29:50 +0000
Message-ID: <235181.c1570145959@nixpkgs.nixlore.dev>
In-Reply-To: <235181@nixpkgs.nixlore.dev>
References: <235181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235181#issuecomment-1570145959
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a fix: `rope` never supported OCaml ≥ 5 and `ocaml-ng.ocamlPackages_latest.benchmark` currently fails to build.
