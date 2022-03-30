From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.desktop-notifier: 3.3.5 -> 3.4.0
Date: Wed, 30 Mar 2022 12:26:48 +0000
Message-ID: <166408.patch.cec30d5845d0@nixpkgs.nixlore.dev>
In-Reply-To: <166408@nixpkgs.nixlore.dev>
References: <166408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166408/commits/cec30d5845d0aa7a80c1740ce6dfb11c47d7b57e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/desktop-notifier/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/desktop-notifier/default.nix b/pkgs/development/python-modules/desktop-notifier/default.nix
index e0463a6c30c8..6a2d3bacb12e 100644
--- a/pkgs/development/python-modules/desktop-notifier/default.nix
+++ b/pkgs/development/python-modules/desktop-notifier/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "desktop-notifier";
-  version = "3.3.5";
+  version = "3.4.0";
   format = "pyproject";
   disabled = pythonOlder "3.6";
 
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "SamSchott";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-tXvA1EddTrOcTupQqZrX58jXiAqB5gMJP+OE3fZxGJI=";
+    sha256 = "sha256-lOXoiWY6gyWBL4RLrvslqcMmwtjMTOaHJZzsDO+C/F4=";
   };
 
   propagatedBuildInputs = [
