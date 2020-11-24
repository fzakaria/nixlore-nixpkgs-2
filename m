From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/13]_ocamlPackages.cstruct:_4.0.0_=E2=86=92_5.0.0?=
Date: Tue, 24 Nov 2020 07:18:39 +0000
Message-ID: <104245.c732705458@nixpkgs.nixlore.dev>
In-Reply-To: <104245@nixpkgs.nixlore.dev>
References: <104245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104245#issuecomment-732705458
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dune 2 is sort of viral: if you build a library A with dune 2 that depends on library B that is itself built with dune, then library B must be built with dune 2.

As nowadays, some libraries depend on dune 2 (i.e., cannot be built with dune 1), e.g., some JaneStreet libraries at version 0.14 (not in nixpkgs yet), I progressively switch their reverse dependencies to dune 2.
