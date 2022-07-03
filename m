From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] synapse-admin: source build
Date: Sun, 03 Jul 2022 15:39:53 +0000
Message-ID: <180020.patch.5c15250962e7@nixpkgs.nixlore.dev>
In-Reply-To: <180020@nixpkgs.nixlore.dev>
References: <180020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180020/commits/5c15250962e7a856896063e7cf88a3c5dd63710f
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Now it's possible to deploy custom patches to the project more easily.
* Force a default homeserver url (which only works via injecting it via
  `process.env` on build-time).
---
 pkgs/tools/admin/synapse-admin/default.nix  |    49 +-
 pkgs/tools/admin/synapse-admin/package.json |    61 +
 pkgs/tools/admin/synapse-admin/yarn.lock    | 12141 +++++++++++++++++
 pkgs/tools/admin/synapse-admin/yarn.nix     | 12589 ++++++++++++++++++
 4 files changed, 24832 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/tools/admin/synapse-admin/package.json
 create mode 100644 pkgs/tools/admin/synapse-admin/yarn.lock
 create mode 100644 pkgs/tools/admin/synapse-admin/yarn.nix

[nixlore: this patch is 1127161 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/admin/synapse-admin/default.nix b/pkgs/tools/admin/synapse-admin/default.nix
diff --git a/pkgs/tools/admin/synapse-admin/package.json b/pkgs/tools/admin/synapse-admin/package.json
diff --git a/pkgs/tools/admin/synapse-admin/yarn.lock b/pkgs/tools/admin/synapse-admin/yarn.lock
diff --git a/pkgs/tools/admin/synapse-admin/yarn.nix b/pkgs/tools/admin/synapse-admin/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/5c15250962e7a856896063e7cf88a3c5dd63710f.patch
