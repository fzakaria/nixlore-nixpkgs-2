From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] synapse-admin: 0.8.5 -> 0.8.7
Date: Sun, 26 Mar 2023 13:02:14 +0000
Message-ID: <223239.patch.c667e925e6d7@nixpkgs.nixlore.dev>
In-Reply-To: <223239@nixpkgs.nixlore.dev>
References: <223239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223239/commits/c667e925e6d79ae9d49d809832fcd1efb81812a2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/Awesome-Technologies/synapse-admin/compare/0.8.5...0.8.7

Note: I had to regenerate `yarn.lock` before doing the update because
otherwise the offline-build in the sandbox would complain about missing
dependencies.

This update contains mostly dependency updates and most notably support
for the federation admin API[1].

[1] https://matrix-org.github.io/synapse/latest/usage/administration/admin_api/federation.html

(cherry picked from commit fac1858b39d01c4c0ab721caab872c526c5ed43c)
---
 pkgs/tools/admin/synapse-admin/default.nix  |     6 +-
 pkgs/tools/admin/synapse-admin/package.json |    16 +-
 pkgs/tools/admin/synapse-admin/yarn.lock    | 10384 ++++++++----------
 pkgs/tools/admin/synapse-admin/yarn.nix     |  8000 ++++++--------
 4 files changed, 8265 insertions(+), 10141 deletions(-)

[nixlore: this patch is 1267748 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/admin/synapse-admin/default.nix b/pkgs/tools/admin/synapse-admin/default.nix
diff --git a/pkgs/tools/admin/synapse-admin/package.json b/pkgs/tools/admin/synapse-admin/package.json
diff --git a/pkgs/tools/admin/synapse-admin/yarn.lock b/pkgs/tools/admin/synapse-admin/yarn.lock
diff --git a/pkgs/tools/admin/synapse-admin/yarn.nix b/pkgs/tools/admin/synapse-admin/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/c667e925e6d79ae9d49d809832fcd1efb81812a2.patch
