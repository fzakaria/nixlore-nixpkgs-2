From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Revert "[23.05] gitlab: 16.1.4 -> 16.3.1"
Date: Wed, 06 Sep 2023 13:45:22 +0000
Message-ID: <253631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253631
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#253405

> `Sep 06 15:23:31 gitlab gitaly[1459]: unclean Gitaly shutdown: unsupported Git version: "2.40.1"`

this somehow was not caught by the tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/253631
base-commit: 6f3f6d4de91ed78f51909c1af0a1ace2a80434e7
