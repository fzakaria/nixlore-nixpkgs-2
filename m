From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gcc/{11,12}: update buildFlags for `--disable-bootstrap` case
Date: Fri, 24 Feb 2023 09:27:01 +0000
Message-ID: <217995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217995
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit updates the `buildFlags`, which is a single string with one of four possibilities:

  - ""
  - "profiled"
  - "bootstrap"
  - "profiledbootstrap"

Previously only the last two were possible.  Since 2ea34825020a74e5d62fb1a2fe819b165803ffd1 all four are possible.

Because I bungled the `--base` flag to `git hub pull new` on https://github.com/NixOS/nixpkgs/pull/217980

---
GitHub: https://github.com/NixOS/nixpkgs/pull/217995
base-commit: ac79516061d6fdcf8c32aafa8a3e48ac377ae33e
