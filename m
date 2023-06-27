From: "Mohamed A. Elmeligy" <mohamedayman.fcis@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] xfce-polkit: init at 0.3
Date: Tue, 27 Jun 2023 12:17:12 +0000
Message-ID: <240110.patch.c4baf225c184@nixpkgs.nixlore.dev>
In-Reply-To: <240110@nixpkgs.nixlore.dev>
References: <240110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240110/commits/c4baf225c1842554a095cfd475d5b59d154b58f0
X-GitHub-Login: baronleonardo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- A simple PolicyKit authentication agent for XFCE
---
 pkgs/desktops/xfce/core/xfce-polkit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/xfce/core/xfce-polkit/default.nix b/pkgs/desktops/xfce/core/xfce-polkit/default.nix
index 071118b01e8c..1c10869b7e4c 100644
--- a/pkgs/desktops/xfce/core/xfce-polkit/default.nix
+++ b/pkgs/desktops/xfce/core/xfce-polkit/default.nix
@@ -18,11 +18,11 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    glib
     pkg-config
   ];
 
   buildInputs = [
+    glib
     libxfce4ui
     gtk3
     polkit
