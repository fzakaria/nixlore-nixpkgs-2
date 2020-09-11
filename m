From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] release*: Support nixpkgsArgs for all release-*.nix files
Date: Fri, 11 Sep 2020 16:24:45 +0000
Message-ID: <97790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97790
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This is a bit dirty because there's no easy way to propagate these function arguments while still allowing --arg from the command line. But at least you can now pass `nixpkgsArgs` for `release-small.nix` and co.

###### Things done
- [x] Checked that the modified files still evaluate with `nix-instantiate <file> -A <TAB>`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97790
base-commit: 607f5a6755dddb0b6ecce5bb227234db1a527501
