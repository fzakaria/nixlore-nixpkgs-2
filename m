From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qiling: add missing pyyaml dep
Date: Sun, 20 Mar 2022 16:55:24 +0000
Message-ID: <164992.patch.2dd7b537edee@nixpkgs.nixlore.dev>
In-Reply-To: <164992@nixpkgs.nixlore.dev>
References: <164992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164992/commits/2dd7b537edeec4ed171967573198b814eaf96078
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qiling/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/qiling/default.nix b/pkgs/development/python-modules/qiling/default.nix
index 51c762c81075..6b54409c0af9 100644
--- a/pkgs/development/python-modules/qiling/default.nix
+++ b/pkgs/development/python-modules/qiling/default.nix
@@ -9,6 +9,7 @@
 , pefile
 , pyelftools
 , python-registry
+, pyyaml
 , unicorn
 }:
 
@@ -30,6 +31,7 @@ buildPythonPackage rec {
     pefile
     pyelftools
     python-registry
+    pyyaml
     unicorn
   ];
 
