From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] onlykey: init at 5.3.3
Date: Fri, 20 Aug 2021 16:25:29 +0000
Message-ID: <134966.patch.8582286fa0a2@nixpkgs.nixlore.dev>
In-Reply-To: <134966@nixpkgs.nixlore.dev>
References: <134966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134966/commits/8582286fa0a2b21f5b324f16b410a6fee62c2a7a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
(cherry picked from commit f4498d111821fd5db927fdf2fe297c9241a81c31)
---
 pkgs/tools/security/onlykey/default.nix       |   82 +
 pkgs/tools/security/onlykey/generate.sh       |    5 +
 pkgs/tools/security/onlykey/node-packages.nix | 7716 +++++++++++++++++
 pkgs/tools/security/onlykey/onlykey.nix       |   17 +
 pkgs/tools/security/onlykey/package.json      |    3 +
 pkgs/top-level/all-packages.nix               |    2 +
 6 files changed, 7825 insertions(+)
 create mode 100644 pkgs/tools/security/onlykey/default.nix
 create mode 100755 pkgs/tools/security/onlykey/generate.sh
 create mode 100644 pkgs/tools/security/onlykey/node-packages.nix
 create mode 100644 pkgs/tools/security/onlykey/onlykey.nix
 create mode 100644 pkgs/tools/security/onlykey/package.json

[nixlore: this patch is 280260 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/security/onlykey/default.nix b/pkgs/tools/security/onlykey/default.nix
diff --git a/pkgs/tools/security/onlykey/generate.sh b/pkgs/tools/security/onlykey/generate.sh
diff --git a/pkgs/tools/security/onlykey/node-packages.nix b/pkgs/tools/security/onlykey/node-packages.nix
diff --git a/pkgs/tools/security/onlykey/onlykey.nix b/pkgs/tools/security/onlykey/onlykey.nix
diff --git a/pkgs/tools/security/onlykey/package.json b/pkgs/tools/security/onlykey/package.json
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/8582286fa0a2b21f5b324f16b410a6fee62c2a7a.patch
