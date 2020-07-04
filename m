From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kubebox: init at 0.8.0
Date: Sat, 04 Jul 2020 02:13:00 +0000
Message-ID: <92243.patch.46a29fdd1fa5@nixpkgs.nixlore.dev>
In-Reply-To: <92243@nixpkgs.nixlore.dev>
References: <92243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92243/commits/46a29fdd1fa5893c05741fb8db9a671362503f53
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(also updates a bunch of other stuff : !fear!)
---
 pkgs/development/node-packages/node-packages.json | 1 +
 pkgs/top-level/all-packages.nix                   | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index c8961efa755a..843251007e70 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -105,6 +105,7 @@
 , "json-server"
 , "jsonlint"
 , "karma"
+, "kubebox"
 , "lcov-result-merger"
 , "leetcode-cli"
 , "lerna"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9fb087e8b6ad..18b55b0e341a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10855,6 +10855,8 @@ in
 
   kube-aws = callPackage ../development/tools/kube-aws { };
 
+  kubebox = nodePackages.kubebox;
+
   kubectx = callPackage ../development/tools/kubectx { };
 
   kube-prompt = callPackage ../development/tools/kube-prompt { };
