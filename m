From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xorg: regenerate default.nix
Date: Tue, 22 Jun 2021 12:17:55 +0000
Message-ID: <127791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127791
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [commit history for `pkgs/servers/x11/xorg/default.nix`](https://github.com/NixOS/nixpkgs/commits/master/pkgs/servers/x11/xorg/default.nix) makes no sense to me: f49c857a1d235d9465737bdf53b58fdeb457b105 updates `fonttosfnt` to 1.2.2 in both files, but then the diff for the next commit 91171e295574bd7721cafeaf4200c807952275a7 shows 1.2.1 in `default.nix` in an *unmodified* line.

Anyway, I have no idea what happened or how it happened, but now `tarballs.list` and `default.nix` are out of sync.

This PR is the result of `./generate-expr-from-tarballs.pl tarballs.list`.

cc @jtojnar @jonringer

---
GitHub: https://github.com/NixOS/nixpkgs/pull/127791
base-commit: b81365e587715f3cbc59a19ff5a8c6946e567c9b
