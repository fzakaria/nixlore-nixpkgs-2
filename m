From: "god464" <god464@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix
Date: Wed, 06 Sep 2023 12:45:49 +0000
Message-ID: <253625.patch.772e7f4dfb37@nixpkgs.nixlore.dev>
In-Reply-To: <253625@nixpkgs.nixlore.dev>
References: <253625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253625/commits/772e7f4dfb3748f7d605ada0959c1f1c89af5691
X-GitHub-Login: god464
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/aliases.nix | 1 -
 pkgs/top-level/all-packages.nix            | 2 ++
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
index d476047dae6f..2ebe88a96a91 100644
--- a/pkgs/development/node-packages/aliases.nix
+++ b/pkgs/development/node-packages/aliases.nix
@@ -116,6 +116,5 @@ mapAliases {
   inherit (pkgs) write-good; # added 2023-08-20
   inherit (pkgs) yaml-language-server; # added 2023-09-05
   inherit (pkgs) yo; # added 2023-08-20
-  inherit (pkgs) standard; # added 2023-09-10
   zx = pkgs.zx; # added 2023-08-01
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 887e05b63691..11d5e41bb9d3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -42220,4 +42220,6 @@ with pkgs;
   ssl-proxy = callPackage ../tools/networking/ssl-proxy { };
 
   code-maat = callPackage ../development/tools/code-maat {};
+
+  standard = callPackage ../development/tools/standard { };
 }
