From: "Hugh O'Brien" <git@hughobrien.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] moolticute: add hughobrien as maintainer
Date: Thu, 15 Dec 2022 04:10:50 +0000
Message-ID: <206185.patch.acbd29b2fee9@nixpkgs.nixlore.dev>
In-Reply-To: <206185@nixpkgs.nixlore.dev>
References: <206185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206185/commits/acbd29b2fee971137412d71a3cc149022eebdddc
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               | 6 ++++++
 pkgs/applications/misc/moolticute/default.nix | 6 +++++-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0766a6c9868d..c6f7ae2c4401 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5840,6 +5840,12 @@
     githubId = 1592375;
     name = "Walter Huf";
   };
+  hughobrien = {
+    email = "github@hughobrien.ie";
+    github = "hughobrien";
+    githubId = 3400690;
+    name = "Hugh O'Brien";
+  };
   hugolgst = {
     email = "hugo.lageneste@pm.me";
     github = "hugolgst";
diff --git a/pkgs/applications/misc/moolticute/default.nix b/pkgs/applications/misc/moolticute/default.nix
index 1525fb86f828..854a1e4039f3 100644
--- a/pkgs/applications/misc/moolticute/default.nix
+++ b/pkgs/applications/misc/moolticute/default.nix
@@ -40,7 +40,11 @@ mkDerivation rec {
     '';
     homepage = "https://github.com/mooltipass/moolticute";
     license = licenses.gpl3Plus;
-    maintainers = [ maintainers.kirikaza ];
+    maintainers =
+      [
+        maintainers.kirikaza
+        maintainers.hughobrien
+      ];
     platforms = platforms.linux;
   };
 }
