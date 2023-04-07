From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] alacritty: fix cross
Date: Fri, 07 Apr 2023 07:35:22 +0000
Message-ID: <225119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225119
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit fixes cross compilation of alacritty by:

1. If xdg-utils.meta.broken (see       https://github.com/NixOS/nixpkgs/pull/225112#issuecomment-1500354929),       late-bind it via runtime $PATH rather than compile-time       reference.

2. Use `$STRIP` instead of `strip`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/225119
base-commit: 1164354c9850313fd1bd24e34a8908157c1f980c
