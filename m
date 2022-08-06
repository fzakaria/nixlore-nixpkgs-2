From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neovim plugin infrastructure
Date: Sat, 06 Aug 2022 09:32:08 +0000
Message-ID: <185397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185397
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As reported in https://github.com/NixOS/nixpkgs/pull/178180#issuecomment-1197726116, buildNeovimPluginFrom2Nix (currently) ignores the "src" which is confusing.
https://github.com/NixOS/nixpkgs/blob/551e65e946d7261f956175845a739072dd2ac6e0/pkgs/applications/editors/vim/plugins/generated.nix#L3156

Solutions:
1. either dont write src so it's clear we are using the version from the lua package
2. we use the "src" version but it means we need

This is sthg I am invested in so I've assigned it to myself.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185397
