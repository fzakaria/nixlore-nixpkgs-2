From: "nashamri" <designernasser@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dropbox: Fix missing icon from the desktop item
Date: Sat, 06 Nov 2021 20:23:20 +0000
Message-ID: <144923.patch.a529337334ec@nixpkgs.nixlore.dev>
In-Reply-To: <144923@nixpkgs.nixlore.dev>
References: <144923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144923/commits/a529337334ec8b4a5331c9ae8e481582f8c74423
X-GitHub-Login: nashamri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/dropbox/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix
index 845d0f2779c2..9c4340fffedb 100644
--- a/pkgs/applications/networking/dropbox/default.nix
+++ b/pkgs/applications/networking/dropbox/default.nix
@@ -26,6 +26,7 @@ let
     genericName = "File Synchronizer";
     categories = "Network;FileTransfer;";
     startupNotify = "false";
+    icon = "dropbox";
   };
 in
 
