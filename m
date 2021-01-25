From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove go_bootstrap from all-packages.nix
Date: Mon, 25 Jan 2021 17:00:24 +0000
Message-ID: <110794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110794
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it make sense to remove go_bootstrap from `all-packages.nix`?
No-one is supposed to use it except for the expressions in `pkgs/development/compilers/go`.
Also, vulnix creates a lot of reports regarding it which just clutter the issue tracker.

cc @NixOS/golang

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110794
