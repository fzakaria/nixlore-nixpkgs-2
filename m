From: =?utf-8?q?Eduardo_S=C3=A1nchez_Mu=C3=B1oz?= <esm@eduardosm.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] seafile-client: add eduardosm as maintainer
Date: Mon, 10 May 2021 23:35:03 +0000
Message-ID: <122506.patch.46c38dcbfcff@nixpkgs.nixlore.dev>
In-Reply-To: <122506@nixpkgs.nixlore.dev>
References: <122506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122506/commits/46c38dcbfcff42b0fef3d17566598ed11369a4d0
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/seafile-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/seafile-client/default.nix b/pkgs/applications/networking/seafile-client/default.nix
index ddb9a32dae26..6b73f03531d0 100644
--- a/pkgs/applications/networking/seafile-client/default.nix
+++ b/pkgs/applications/networking/seafile-client/default.nix
@@ -14,7 +14,7 @@ mkDerivation rec {
   };
 
   patches = [
-    # Fix #122505
+    # Fix compilation failure with "error: template with C linkage", fixes #122505
     (fetchpatch {
       url = "https://aur.archlinux.org/cgit/aur.git/plain/fix_build_with_glib2.diff?h=seafile-client&id=7be253aaa2bdb6771721f45aa08bc875c8001c5a";
       name = "fix_build_with_glib2.diff";
@@ -38,6 +38,6 @@ mkDerivation rec {
     description = "Desktop client for Seafile, the Next-generation Open Source Cloud Storage";
     license = licenses.asl20;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ eduardosm ];
   };
 }
