From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 78/95] python3Packages.folium: 0.12.1.post1 -> 0.13.0
Date: Fri, 04 Nov 2022 07:14:44 +0000
Message-ID: <199470.patch.0dd593a1bb01@nixpkgs.nixlore.dev>
In-Reply-To: <199470@nixpkgs.nixlore.dev>
References: <199470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199470/commits/0dd593a1bb013d7fd781fe77e30f4b1c66f26e74
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/folium/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/folium/default.nix b/pkgs/development/python-modules/folium/default.nix
index 9b8f3c080bae..ff80b587d6bd 100644
--- a/pkgs/development/python-modules/folium/default.nix
+++ b/pkgs/development/python-modules/folium/default.nix
@@ -17,15 +17,15 @@
 
 buildPythonPackage rec {
   pname = "folium";
-  version = "0.12.1.post1";
+  version = "0.13.0";
 
   disabled = pythonOlder "3.5";
 
   src = fetchFromGitHub {
     owner = "python-visualization";
     repo = "folium";
-    rev = "v${version}";
-    sha256 = "sha256-4UseN/3ojZdDUopwZLpHZEBon1qDDvCWfdzxodi/BeA=";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-BgBVFikQ82p3EkFhfxtrL6bSKyTgOnfe/x8kFGK7TQE=";
   };
 
   patches = [
