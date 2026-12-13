From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain: 1.5.2 -> 1.6.0
Date: Sun, 13 Dec 2026 08:00:14 +0000
Message-ID: <601736.patch.140bde854232@nixpkgs.nixlore.dev>
In-Reply-To: <601736@nixpkgs.nixlore.dev>
References: <601736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601736/commits/140bde8542329754d6f93b93785d6702c752b557
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain/default.nix b/pkgs/development/python-modules/langchain/default.nix
index 7a7180c2dc69..5e59c579ac4d 100644
--- a/pkgs/development/python-modules/langchain/default.nix
+++ b/pkgs/development/python-modules/langchain/default.nix
@@ -46,14 +46,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langchain";
-  version = "1.5.2";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain==${finalAttrs.version}";
-    hash = "sha256-vKod7yWBB3Z/8urzsUJcHp4SA+n04e4CagufIql8qMw=";
+    hash = "sha256-3X17jOpR/7s+nmr4ol5W/ugGJF+q10WN0hiL93U+0l0=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/langchain_v1";
