From: "Jake Gillberg" <jake.gillberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waybar: 0.9.3 -> 0.9.4
Date: Mon, 02 Nov 2020 13:16:12 +0000
Message-ID: <102483.patch.f85aa07a4b4d@nixpkgs.nixlore.dev>
In-Reply-To: <102483@nixpkgs.nixlore.dev>
References: <102483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102483/commits/f85aa07a4b4dbbc3e7c0d33e017152a8d8becf44
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was frustrated with https://github.com/Alexays/Waybar/issues/739

(cherry picked from commit 6535c9f1da5d863922ac42652e3b8a31fc2ee822)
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
