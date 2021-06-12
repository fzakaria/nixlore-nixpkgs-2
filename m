From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/console: allow console.font to be a path
Date: Sat, 12 Jun 2021 10:35:23 +0000
Message-ID: <126658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126658
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for `console.keyMap`, all uses of this option are compatible with paths. This allows doing things like `console.font = pkgs.runCommand ...`.

cc @rnhmjoj

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126658
base-commit: 1fe827462c840649f77cf1e2d722c60a640d7787
