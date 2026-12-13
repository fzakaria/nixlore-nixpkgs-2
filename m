From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiopnsense: 1.6.2 -> 1.6.3
Date: Sun, 13 Dec 2026 04:15:26 +0000
Message-ID: <601667.patch.4dcaf1a309a0@nixpkgs.nixlore.dev>
In-Reply-To: <601667@nixpkgs.nixlore.dev>
References: <601667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601667/commits/4dcaf1a309a092df5d9dd48afc476d35df32ff3f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiopnsense/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiopnsense/default.nix b/pkgs/development/python-modules/aiopnsense/default.nix
index ddee1ac34767..fe095674013d 100644
--- a/pkgs/development/python-modules/aiopnsense/default.nix
+++ b/pkgs/development/python-modules/aiopnsense/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiopnsense";
-  version = "1.6.2";
+  version = "1.6.3";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -25,7 +25,7 @@ buildPythonPackage (finalAttrs: {
     owner = "Snuffy2";
     repo = "aiopnsense";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZXmb4hjrqNHeqYAFhVGgzd1s1MvUQ7vDsZf+Ecr5Jxg=";
+    hash = "sha256-tkmAAilb4/1QLGbAf6s/W8kBU4D7wowujLatz/qZkJE=";
   };
 
   build-system = [ setuptools ];
