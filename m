From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] dosage: Add six dependency
Date: Tue, 03 Aug 2021 11:18:55 +0000
Message-ID: <132535.patch.f294048be408@nixpkgs.nixlore.dev>
In-Reply-To: <132535@nixpkgs.nixlore.dev>
References: <132535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132535/commits/f294048be408b2e8234eb57782c1ec5e35fc2b6e
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/dosage/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/dosage/default.nix b/pkgs/applications/graphics/dosage/default.nix
index bb0ccd4a59c4..e5e77dccbbb4 100644
--- a/pkgs/applications/graphics/dosage/default.nix
+++ b/pkgs/applications/graphics/dosage/default.nix
@@ -16,7 +16,7 @@ python3Packages.buildPythonApplication rec {
   nativeBuildInputs = with python3Packages; [ setuptools-scm ];
 
   propagatedBuildInputs = with python3Packages; [
-    colorama imagesize lxml requests setuptools
+    colorama imagesize lxml requests setuptools six
   ];
 
   disabled = python3Packages.pythonOlder "3.3";
