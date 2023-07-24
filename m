From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: no way to override pkgsCross.*.stdenv.cc
Date: Mon, 24 Jul 2023 10:51:04 +0000
Message-ID: <245168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245168
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The construction of `pkgsCross` doesn't give us any way to override `stdenv.cc`.

For example, you can't use `pkgsCross` to build a *specific version* of a `(build==host)!=target` compiler.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245168
