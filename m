From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/13]_ocamlPackages:_irmin_2.2.0_=E2=86=92_2.4.0;_g?= =?utf-8?q?it:_2.13_=E2=86=92_3.2.0;_and_related_changes?=
Date: Sat, 13 Feb 2021 10:56:52 +0000
Message-ID: <110184.c778599582@nixpkgs.nixlore.dev>
In-Reply-To: <110184@nixpkgs.nixlore.dev>
References: <110184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110184#issuecomment-778599582
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `decompress` won’t build with OCaml < 4.07:

It doesn't support those versions anymore, I've now adjusted `minimumOCamlVersion` accordingly. It doesn't seem to me that we need `decompress` for 4.06 and below.
