From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] kbfs: buildFlags -> tags
Date: Thu, 05 Aug 2021 23:10:46 +0000
Message-ID: <132833.patch.e5af91f77929@nixpkgs.nixlore.dev>
In-Reply-To: <132833@nixpkgs.nixlore.dev>
References: <132833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132833/commits/e5af91f7792976531ffe7181259566e0791010eb
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/keybase/kbfs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/keybase/kbfs.nix b/pkgs/tools/security/keybase/kbfs.nix
index 67abb57394cd..dc49f9d9e77d 100644
--- a/pkgs/tools/security/keybase/kbfs.nix
+++ b/pkgs/tools/security/keybase/kbfs.nix
@@ -10,7 +10,7 @@ buildGoPackage {
 
   dontRenameImports = true;
 
-  buildFlags = [ "-tags production" ];
+  tags = [ "production" ];
 
   meta = with lib; {
     homepage = "https://keybase.io/docs/kbfs";
