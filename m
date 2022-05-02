From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <viraptor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ssh-import-id: add self to maintainers
Date: Mon, 02 May 2022 11:04:24 +0000
Message-ID: <171237.patch.21bf58c74a79@nixpkgs.nixlore.dev>
In-Reply-To: <171237@nixpkgs.nixlore.dev>
References: <171237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171237/commits/21bf58c74a7971776b003a837444652bf755128f
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/ssh-import-id/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/ssh-import-id/default.nix b/pkgs/tools/admin/ssh-import-id/default.nix
index 2e457c6df9b3..e4202033b99c 100644
--- a/pkgs/tools/admin/ssh-import-id/default.nix
+++ b/pkgs/tools/admin/ssh-import-id/default.nix
@@ -38,7 +38,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Retrieves an SSH public key and installs it locally";
     license = licenses.gpl3;
-    maintainers = with maintainers; [ mkg20001 ];
+    maintainers = with maintainers; [ mkg20001 viraptor ];
     platforms = platforms.unix;
   };
 }
