From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/95] python3Packages.Shapely: 1.8.4 -> 1.8.5.post1
Date: Fri, 04 Nov 2022 07:14:21 +0000
Message-ID: <199470.patch.78f38d8557aa@nixpkgs.nixlore.dev>
In-Reply-To: <199470@nixpkgs.nixlore.dev>
References: <199470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199470/commits/78f38d8557aa743c25909e4ad6f114f7040ee2fb
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shapely/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/shapely/default.nix b/pkgs/development/python-modules/shapely/default.nix
index fda2645105f6..d1b057b7d1c1 100644
--- a/pkgs/development/python-modules/shapely/default.nix
+++ b/pkgs/development/python-modules/shapely/default.nix
@@ -12,12 +12,12 @@
 
 buildPythonPackage rec {
   pname = "Shapely";
-  version = "1.8.4";
+  version = "1.8.5.post1";
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-oZXlHKr6IYKR8suqP+9p/TNTyT7EtlsqRyLEz0DDGYw=";
+    sha256 = "sha256-7zvnBcPqwoKigFjmxuVQNBmyUPSCMg3yFyq8vqZCyDE=";
   };
 
   nativeBuildInputs = [
