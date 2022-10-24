From: "Chao Guo" <jeffguorg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fix syntax
Date: Mon, 24 Oct 2022 15:25:14 +0000
Message-ID: <197582.patch.1216c6517ccc@nixpkgs.nixlore.dev>
In-Reply-To: <197582@nixpkgs.nixlore.dev>
References: <197582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197582/commits/1216c6517cccfb3a534e98ee895ae0478c93cb2f
X-GitHub-Login: jeffguorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/gophernotes/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/gophernotes/default.nix b/pkgs/applications/editors/gophernotes/default.nix
index b426185da966..322be2950a47 100644
--- a/pkgs/applications/editors/gophernotes/default.nix
+++ b/pkgs/applications/editors/gophernotes/default.nix
@@ -19,7 +19,7 @@ buildGoModule rec {
   
   # Allow gophernotes to reach go paths when pulling down third party modules
   # or it might fail, complaining that it cannot find GOROOT
-  allowGoReference = allowGoReference;
+  inherit allowGoReference;
 
   meta = with lib; {
     description = "Go kernel for Jupyter notebooks";
