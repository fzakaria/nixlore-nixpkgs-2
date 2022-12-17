From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.editdistance: 0.6.1 -> 0.6.2
Date: Sat, 17 Dec 2022 22:54:31 +0000
Message-ID: <206629.patch.d7f653daffe3@nixpkgs.nixlore.dev>
In-Reply-To: <206629@nixpkgs.nixlore.dev>
References: <206629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206629/commits/d7f653daffe3b84afbc80dbb6904828aa375a593
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/editdistance/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/editdistance/default.nix b/pkgs/development/python-modules/editdistance/default.nix
index 41d4a5003424..c39d3b3950df 100644
--- a/pkgs/development/python-modules/editdistance/default.nix
+++ b/pkgs/development/python-modules/editdistance/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "editdistance";
-  version = "0.6.1";
+  version = "0.6.2";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -16,8 +16,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "roy-ht";
     repo = pname;
-    rev = "v${version}";
-    hash = "sha256-c0TdH1nJAKrepatCSCTLaKsDv9NKruMQadCjclKGxBw=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-UFHWSWFMuyQRFCgXGWVzUO0jnNQudI8giac7orrFPoY=";
   };
 
   nativeBuildInputs = [
