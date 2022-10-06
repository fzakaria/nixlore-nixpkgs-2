From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/data/fonts/linja-sike/default.nix
Date: Thu, 06 Oct 2022 22:16:43 +0000
Message-ID: <194819.patch.fa25dcb6d815@nixpkgs.nixlore.dev>
In-Reply-To: <194819@nixpkgs.nixlore.dev>
References: <194819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194819/commits/fa25dcb6d815754cd3d5cbf62250526a2981e050
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/linja-sike/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/linja-sike/default.nix b/pkgs/data/fonts/linja-sike/default.nix
index f2b2e0da23a0..88c723bff22b 100644
--- a/pkgs/data/fonts/linja-sike/default.nix
+++ b/pkgs/data/fonts/linja-sike/default.nix
@@ -12,7 +12,7 @@ fetchurl {
     install -D $downloadedFile $out/share/fonts/opentype/linja-sike.otf
   '';
 
-  sha256 = "sha256-TJcKIK6byBb9/zyoKHTmhMpOGwHYG/ZPmm72huSO/Yo=";
+  sha256 = "sha256-LkjG1Oao/LqKwI+eRZPzShTh7lz5DkooltXm7vxZC9w=";
 
   meta = with lib; {
     description = "An extensive sitelen pona font by lipamanka";
