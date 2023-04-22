From: "0xMRTT" <0xMRTT@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] schemes: add main program to meta
Date: Sat, 22 Apr 2023 23:33:41 +0000
Message-ID: <227706.patch.374637008ae2@nixpkgs.nixlore.dev>
In-Reply-To: <227706@nixpkgs.nixlore.dev>
References: <227706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227706/commits/374637008ae21b0f3e2b66b3e6c7f80f162c7cf4
X-GitHub-Login: 0xMRTT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/schemes/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/schemes/default.nix b/pkgs/applications/misc/schemes/default.nix
index 9d9195f0ea57..5abcb7865002 100644
--- a/pkgs/applications/misc/schemes/default.nix
+++ b/pkgs/applications/misc/schemes/default.nix
@@ -51,6 +51,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Edit GtkSourceView style-schemes for an application or platform";
     homepage = "https://gitlab.gnome.org/chergert/schemes";
+    mainProgram = "schemes";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ _0xMRTT ];
     platforms = platforms.linux;
