From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_coq=5F8=5F13:_init_at_8.13+=CE=B21?=
Date: Fri, 11 Dec 2020 05:17:54 +0000
Message-ID: <106427.c742975106@nixpkgs.nixlore.dev>
In-Reply-To: <106427@nixpkgs.nixlore.dev>
References: <106427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106427#issuecomment-742975106
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > How many of them should we keep? And which ones?
> 
> How does this selection work in other languages? I think for OCaml we also keep all the versions in a given range (currently, we have 13, from OCaml 4.00 to OCaml 4.12). Are there examples of language compilers for which some intermediate versions are dropped from nixpkgs?

General rule is 3 versions. I think terrarform is a recent example I have seen.

Keeping all patch versions is not required. We can keep different major versions and minor versions of there is a use case.
