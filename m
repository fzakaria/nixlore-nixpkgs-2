From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Apply suggestions from code review
Date: Thu, 15 Jul 2021 12:42:15 +0000
Message-ID: <130270.patch.9d651245cf8d@nixpkgs.nixlore.dev>
In-Reply-To: <130270@nixpkgs.nixlore.dev>
References: <130270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130270/commits/9d651245cf8d411f37d0516bf0e24e35752a2d25
X-GitHub-Login: savannidgerinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/1password-gui/default.nix             | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/misc/1password-gui/default.nix b/pkgs/applications/misc/1password-gui/default.nix
index fbd11b1c9a6a..dc35745e734b 100644
--- a/pkgs/applications/misc/1password-gui/default.nix
+++ b/pkgs/applications/misc/1password-gui/default.nix
@@ -106,13 +106,13 @@ stdenv.mkDerivation rec {
       runHook postInstall
     '';
 
-    passthru.updateScript = ./update.sh;
+  passthru.updateScript = ./update.sh;
 
-    meta = with lib; {
-      description = "Multi-platform password manager";
-      homepage = "https://1password.com/";
-      license = licenses.unfree;
-      maintainers = with maintainers; [ timstott savannidgerinel ];
-      platforms = [ "x86_64-linux" ];
-    };
-  }
+  meta = with lib; {
+    description = "Multi-platform password manager";
+    homepage = "https://1password.com/";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ timstott savannidgerinel ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
