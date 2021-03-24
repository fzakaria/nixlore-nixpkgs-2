From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.ppxlib:_0.15.0_=E2=86=92_0.22.0?=
Date: Wed, 24 Mar 2021 15:26:53 +0000
Message-ID: <117399.c805920735@nixpkgs.nixlore.dev>
In-Reply-To: <117399@nixpkgs.nixlore.dev>
References: <117399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117399#issuecomment-805920735
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very cool!

This change seems to unbreak everything in 4.12 except for the stuff broken by `js_of_ocaml` and `ocaml-ng.ocamlPackages_4_12.accessor_core` which is still failing.

In `ocamlPackages`, nothing breaks due to this.
