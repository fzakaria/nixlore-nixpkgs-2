From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-26.11] eslint: 10.15.0 -> 10.17.0 (#601594)
Date: Sun, 13 Dec 2026 07:39:35 +0000
Message-ID: <601727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601727
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #601594 (`eslint: 10.16.0 -> 10.17.0`, commit 831e863d8230c63382de85a06f7b3faefbf9d62d) to `release-26.11`, where eslint is at 10.15.0.

The automated backport failed due to conflicts in `pkgs/by-name/es/eslint/package.nix` and `package-lock.json`. Resolved by taking the 10.17.0 versions of both files from the original commit (release branch `package.nix` is otherwise identical).

Cherry-picked with `git cherry-pick -x 831e863d8230c63382de85a06f7b3faefbf9d62d` on top of `origin/release-26.11`.

Tested:
- Built `.#eslint` from this branch on x86_64-linux
- `eslint --version` reports `v10.17.0`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601727
base-commit: 40b095a7ab30a5591ca366380464ce81335d14d5
