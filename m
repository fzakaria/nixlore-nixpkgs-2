From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/types: Fix type description of bool enum values
Date: Sat, 03 Oct 2020 13:16:46 +0000
Message-ID: <99471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99471
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Previously bool values would show as `<bool>`. Discovered by @grahamc

###### Things done
- [x] Built the manual and checked that the `security.audit.enable` option type shows `true` and `false`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/99471
base-commit: f26dcb48507bedfe704ca4374808ee725eae69bc
