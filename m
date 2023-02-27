From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wtfis: 0.5.1 -> 0.6.1
Date: Mon, 27 Feb 2023 03:54:14 +0000
Message-ID: <218554.patch.eb30f33d0a89@nixpkgs.nixlore.dev>
In-Reply-To: <218554@nixpkgs.nixlore.dev>
References: <218554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218554/commits/eb30f33d0a89739e8739f0c4f13cd9a7e5f1e748
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/wtfis/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/wtfis/default.nix b/pkgs/tools/networking/wtfis/default.nix
index 30c2eda8eda0..06c321d99d6e 100644
--- a/pkgs/tools/networking/wtfis/default.nix
+++ b/pkgs/tools/networking/wtfis/default.nix
@@ -6,15 +6,15 @@
 
 let
   pname = "wtfis";
-  version = "0.5.1";
+  version = "0.6.1";
 in python3.pkgs.buildPythonApplication {
   inherit pname version;
 
   src = fetchFromGitHub {
     owner = "pirxthepilot";
     repo = "wtfis";
-    rev = "v${version}";
-    hash = "sha256-XoQ/iJTdZoekA5guxI8POG4NEhN8Up3OuIz344G75ao=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-bHgv5+HoM1hFhpkqml+HxqiMDvKbMqsTH+zYtDrV7Ko=";
   };
 
   patches = [
