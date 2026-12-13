From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qh3: 2.1.0 -> 2.1.2
Date: Sun, 13 Dec 2026 23:40:39 +0000
Message-ID: <602121.patch.bf69f60e617c@nixpkgs.nixlore.dev>
In-Reply-To: <602121@nixpkgs.nixlore.dev>
References: <602121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602121/commits/bf69f60e617ce1a5d8e8a466948acbfac302a5f3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jawah/qh3/compare/v2.1.0...v2.1.2

Changelog: https://github.com/jawah/qh3/blob/v2.1.2/CHANGELOG.rst
---
 pkgs/development/python-modules/qh3/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/qh3/default.nix b/pkgs/development/python-modules/qh3/default.nix
index ae94d4929dec..8fd07b08631c 100644
--- a/pkgs/development/python-modules/qh3/default.nix
+++ b/pkgs/development/python-modules/qh3/default.nix
@@ -16,19 +16,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "qh3";
-  version = "2.1.0";
+  version = "2.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jawah";
     repo = "qh3";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AG5DlbkwqgSlVFGC2DXFNnCSZiinzjWepeA3ZGRYmq4=";
+    hash = "sha256-gUg7xDQJfri9HGG52RzYCN6kX91wLcg3kBDqYaTAnu0=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-yAcT5ZuAi9JeSImVZXDOgSptHQ5KXYMRC26mYOT7edk=";
+    hash = "sha256-LYRqZr//zBtO8ZXw85kfkpB8zxjXW7Du9eww5/AaO44=";
   };
 
   nativeBuildInputs = [
