From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add several missing lisp packages for nyxt-browser
Date: Thu, 09 Jul 2020 04:38:26 +0000
Message-ID: <92763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92763
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The follwing set (at least) are required for next-browser (nyxt)'s "upcoming" version. I have been waiting [four literal months](https://logs.nix.samueldr.com/nixos/2020-04-30#3390471) for them to release so it can be updated, but they appear to have gone implicitly rolling release.

Could these be added to lispPackages:
cl-cffi-gtk cl-markup cl-webengine cl-webkit2 enchant moptilities trivial-features trivial-main-thread trivial-package-local-nicknames uiop

It will then at least be possible to build a derivation locally.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/92763
