From: "Christian Albrecht" <christian.albrecht@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Delete versioned node-packages
Date: Fri, 29 May 2020 20:17:11 +0000
Message-ID: <89184.patch.ca3f5fe13004@nixpkgs.nixlore.dev>
In-Reply-To: <89184@nixpkgs.nixlore.dev>
References: <89184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89184/commits/ca3f5fe13004619cccec33ce4337f8dee29260d4
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/composition-v10.nix         |    17 -
 .../node-packages/composition-v12.nix         |    17 -
 .../node-packages/composition-v13.nix         |    17 -
 .../development/node-packages/default-v12.nix |   129 -
 .../development/node-packages/default-v13.nix |    16 -
 .../node-packages/node-packages-v12.json      |   203 -
 .../node-packages/node-packages-v12.nix       | 84680 ----------------
 .../node-packages/node-packages-v13.json      |     3 -
 .../node-packages/node-packages-v13.nix       |  1451 -
 9 files changed, 86533 deletions(-)
 delete mode 100644 pkgs/development/node-packages/composition-v10.nix
 delete mode 100644 pkgs/development/node-packages/composition-v12.nix
 delete mode 100644 pkgs/development/node-packages/composition-v13.nix
 delete mode 100644 pkgs/development/node-packages/default-v12.nix
 delete mode 100644 pkgs/development/node-packages/default-v13.nix
 delete mode 100644 pkgs/development/node-packages/node-packages-v12.json
 delete mode 100644 pkgs/development/node-packages/node-packages-v12.nix
 delete mode 100644 pkgs/development/node-packages/node-packages-v13.json
 delete mode 100644 pkgs/development/node-packages/node-packages-v13.nix

[nixlore: this patch is 3062991 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/composition-v10.nix b/pkgs/development/node-packages/composition-v10.nix
diff --git a/pkgs/development/node-packages/composition-v12.nix b/pkgs/development/node-packages/composition-v12.nix
diff --git a/pkgs/development/node-packages/composition-v13.nix b/pkgs/development/node-packages/composition-v13.nix
diff --git a/pkgs/development/node-packages/default-v12.nix b/pkgs/development/node-packages/default-v12.nix
diff --git a/pkgs/development/node-packages/default-v13.nix b/pkgs/development/node-packages/default-v13.nix
diff --git a/pkgs/development/node-packages/node-packages-v12.json b/pkgs/development/node-packages/node-packages-v12.json
diff --git a/pkgs/development/node-packages/node-packages-v12.nix b/pkgs/development/node-packages/node-packages-v12.nix
diff --git a/pkgs/development/node-packages/node-packages-v13.json b/pkgs/development/node-packages/node-packages-v13.json
diff --git a/pkgs/development/node-packages/node-packages-v13.nix b/pkgs/development/node-packages/node-packages-v13.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/ca3f5fe13004619cccec33ce4337f8dee29260d4.patch
