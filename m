From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python311Packages.m2crypto: normalize pname
Date: Fri, 18 Aug 2023 20:22:27 +0000
Message-ID: <250027.patch.d37c7dc7446e@nixpkgs.nixlore.dev>
In-Reply-To: <250027@nixpkgs.nixlore.dev>
References: <250027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250027/commits/d37c7dc7446ec7098c21463b13ce4b33ae3944fb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/m2crypto/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/m2crypto/default.nix b/pkgs/development/python-modules/m2crypto/default.nix
index 84d28b815dea..e1e3cfeefda7 100644
--- a/pkgs/development/python-modules/m2crypto/default.nix
+++ b/pkgs/development/python-modules/m2crypto/default.nix
@@ -10,11 +10,12 @@
 
 
 buildPythonPackage rec {
-  pname = "M2Crypto";
+  pname = "m2crypto";
   version = "0.38.0";
 
   src = fetchPypi {
-    inherit pname version;
+    pname = "M2Crypto";
+    inherit version;
     hash = "sha256-mfImCjCQHJSajcbV+CzVMS/7iryS52YzuvIxu7yy3ss=";
   };
 
