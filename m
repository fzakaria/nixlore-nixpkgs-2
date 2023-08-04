From: "max-amb" <maxpeterambaum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nwg-look: init at v0.2.4
Date: Fri, 04 Aug 2023 17:59:18 +0000
Message-ID: <247157.patch.4c713a347949@nixpkgs.nixlore.dev>
In-Reply-To: <247157@nixpkgs.nixlore.dev>
References: <247157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247157/commits/4c713a347949fd3558745b1c242ec0be33ffa1ea
X-GitHub-Login: max-amb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/nwg-look/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/nwg-look/default.nix b/pkgs/applications/misc/nwg-look/default.nix
index b9c092fa5939..50bfa5f123dd 100644
--- a/pkgs/applications/misc/nwg-look/default.nix
+++ b/pkgs/applications/misc/nwg-look/default.nix
@@ -21,7 +21,7 @@ buildGoModule rec {
     owner = "nwg-piotr";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-wUI58qYkVYgES87HQ4octciDlOJ10oJldbUkFgxRUd4=";
+    hash = "sha256-wUI58qYkVYgES87HQ4octciDlOJ10oJldbUkFgxRUd4=";
   };
 
   vendorHash = "sha256-dev+TV6FITd29EfknwHDNI0gLao7gsC95Mg+3qQs93E=";
