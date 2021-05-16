From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] top-level: refactor of all-packages to comply w/ editorconfig-checker
Date: Sun, 16 May 2021 11:28:34 +0000
Message-ID: <123229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123229
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactor of all-packages to comply with editorconfig-checker:

`editorconfig-checker pkgs/top-level/all-packages.nix`
No longer outputs any message.

This refactor was necessary because PR #121546 touches `all-packages.nix` and was erroring on editorconfig-checker. I expect it to fix it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123229
base-commit: 7a1fbc38a4b538450ac0d42aec8a3e513b4d723e
