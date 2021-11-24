From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kitty terminfo is not available as a separate package
Date: Wed, 24 Nov 2021 01:41:43 +0000
Message-ID: <147215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147215
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently terminfo data for kitty can't be installed on a headless server as a separate package.

`kitty` transitively brings in at least 11 packages with total size about 110 Mb.

Without appropriate terminfo kitty can't be used with remote Nix hosts.

Probably it should be done in Nix the same way as in Gentoo: https://gpo.zugaina.org/Search?search=kitty , they provide a separate package for kitty terminfo.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147215
