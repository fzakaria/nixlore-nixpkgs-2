From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.aiohomekit: 2.4.1 -> 2.4.2
Date: Thu, 29 Dec 2022 09:10:41 +0000
Message-ID: <208207.patch.8d846736fafe@nixpkgs.nixlore.dev>
In-Reply-To: <208207@nixpkgs.nixlore.dev>
References: <208207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208207/commits/8d846736fafe648ff5868872485f827ecd19e1e4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Jc2k/aiohomekit/compare/refs/tags/2.4.1...2.4.2

Changelog: https://github.com/Jc2k/aiohomekit/releases/tag/2.4.2
---
 pkgs/development/python-modules/aiohomekit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohomekit/default.nix b/pkgs/development/python-modules/aiohomekit/default.nix
index 40d9003a7ba7..c3790132c3b6 100644
--- a/pkgs/development/python-modules/aiohomekit/default.nix
+++ b/pkgs/development/python-modules/aiohomekit/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "aiohomekit";
-  version = "2.4.1";
+  version = "2.4.2";
   format = "pyproject";
 
   disabled = pythonOlder "3.9";
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "Jc2k";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-xgk42/g5mRQiTjYuUnXCfLnQm6DNIJsvMbBOhr2NncQ=";
+    hash = "sha256-SkmA4SGAhZw1eO/AZSRtjGJVIupwQ/p5o/2R/Sz3JZI=";
   };
 
   nativeBuildInputs = [
