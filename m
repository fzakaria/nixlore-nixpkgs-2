From: "Henri Menke" <henrimenke@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mathematica: 12.1.0 -> 12.1.1
Date: Sun, 23 Aug 2020 23:38:41 +0000
Message-ID: <96126.patch.e1f177fab258@nixpkgs.nixlore.dev>
In-Reply-To: <96126@nixpkgs.nixlore.dev>
References: <96126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96126/commits/e1f177fab25841f6f94bc55c04b5af43ce6b9f1b
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/mathematica/l10ns.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/science/math/mathematica/l10ns.nix b/pkgs/applications/science/math/mathematica/l10ns.nix
index c75c91be059c..8ec6ac5048d5 100644
--- a/pkgs/applications/science/math/mathematica/l10ns.nix
+++ b/pkgs/applications/science/math/mathematica/l10ns.nix
@@ -7,6 +7,12 @@
 let allVersions = with lib; flip map
   # N.B. Versions in this list should be ordered from newest to oldest.
   [
+    {
+      version = "12.1.1";
+      lang = "en";
+      language = "English";
+      sha256 = "02mk8gmv8idnakva1nc7r7mx8ld02lk7jgsj1zbn962aps3bhixd";
+    }
     {
       version = "12.1.0";
       lang = "en";
