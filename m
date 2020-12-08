From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ocamlPackages.janeStreet 0.14.x set
Date: Tue, 08 Dec 2020 15:50:55 +0000
Message-ID: <106356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106356
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been working on updating `cstruct` to 6.0.0, currently I have a few build failures caused by different versions of dependencies being propagated in `tls`. I'm pretty sure this can be fixed by updating `ppx_sexp_conv` to 0.14.1 (which uses a newer `ppxlib`).

This begs the question: Should be provide a 0.14.x `janeStreet` package set? Are there any plans towards this yet? Any possible problems?

cc @vbgl

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106356
