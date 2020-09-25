From: "Jake Gillberg" <jake.gillberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waybar: 0.9.3 -> 0.9.4
Date: Fri, 25 Sep 2020 21:03:30 +0000
Message-ID: <98797.patch.686407c71168@nixpkgs.nixlore.dev>
In-Reply-To: <98797@nixpkgs.nixlore.dev>
References: <98797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98797/commits/686407c711687e92b050f8be34c7738a17ee7bc9
X-GitHub-Login: Jake-Gillberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was frustrated with https://github.com/Alexays/Waybar/issues/739
---
 pkgs/applications/misc/waybar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/waybar/default.nix b/pkgs/applications/misc/waybar/default.nix
index 259eb93771b3..ae2c3ce86bcf 100644
--- a/pkgs/applications/misc/waybar/default.nix
+++ b/pkgs/applications/misc/waybar/default.nix
@@ -11,13 +11,13 @@
 }:
   stdenv.mkDerivation rec {
     pname = "waybar";
-    version = "0.9.3";
+    version = "0.9.4";
 
     src = fetchFromGitHub {
       owner = "Alexays";
       repo = "Waybar";
       rev = version;
-      sha256 = "0ks719khhg2zwpyiwa2079i6962qcxpapm28hmr4ckpsp2n659ck";
+      sha256 = "038vnma7y7z81caywp45yr364bc1aq8d01j5vycyiyfv33nm76fy";
     };
 
     nativeBuildInputs = [
