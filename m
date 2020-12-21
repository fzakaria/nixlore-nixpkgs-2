From: "FliegendeWurst" <2012gdwu@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mathematica: 12.1.1 -> 12.2.0
Date: Mon, 21 Dec 2020 08:09:10 +0000
Message-ID: <107309.patch.e80678636c24@nixpkgs.nixlore.dev>
In-Reply-To: <107309@nixpkgs.nixlore.dev>
References: <107309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107309/commits/e80678636c24c16fff721c5c11624958dfb29d1e
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/mathematica/l10ns.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/science/math/mathematica/l10ns.nix b/pkgs/applications/science/math/mathematica/l10ns.nix
index 8ec6ac5048d5..554a3c8ac401 100644
--- a/pkgs/applications/science/math/mathematica/l10ns.nix
+++ b/pkgs/applications/science/math/mathematica/l10ns.nix
@@ -7,6 +7,12 @@
 let allVersions = with lib; flip map
   # N.B. Versions in this list should be ordered from newest to oldest.
   [
+    {
+      version = "12.2.0";
+      lang = "en";
+      language = "English";
+      sha256 = "3b6676a203c6adb7e9c418a5484b037974287b5be09c64e7dfea74ddc0e400d7";
+    }
     {
       version = "12.1.1";
       lang = "en";
