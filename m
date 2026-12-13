From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.quantulum3: 0.10.0 -> 0.12.0
Date: Sun, 13 Dec 2026 10:59:07 +0000
Message-ID: <601798.patch.5c3c387ab746@nixpkgs.nixlore.dev>
In-Reply-To: <601798@nixpkgs.nixlore.dev>
References: <601798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601798/commits/5c3c387ab7464c778a23839092f10ebaa200f2d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/quantulum3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/quantulum3/default.nix b/pkgs/development/python-modules/quantulum3/default.nix
index 940c09016b2b..af4a86fa9774 100644
--- a/pkgs/development/python-modules/quantulum3/default.nix
+++ b/pkgs/development/python-modules/quantulum3/default.nix
@@ -15,7 +15,7 @@
 }:
 let
   pname = "quantulum3";
-  version = "0.10.0";
+  version = "0.12.0";
 in
 buildPythonPackage {
   inherit version pname;
@@ -25,7 +25,7 @@ buildPythonPackage {
     owner = "nielstron";
     repo = "quantulum3";
     tag = version;
-    hash = "sha256-gE5JNUkIa+x/ottgXEf1WlieUG9mEcKjl3GSC2fWATY=";
+    hash = "sha256-Oehs2noaMmhyUfW0AvuKrsUWnUCUeHCKpFIB3h8DwS4=";
   };
 
   dependencies = [
