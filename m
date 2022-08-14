From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geeqie: 1.7.3 -> 2.0.1
Date: Sun, 14 Aug 2022 19:26:49 +0000
Message-ID: <186698.patch.44a7c41b57a5@nixpkgs.nixlore.dev>
In-Reply-To: <186698@nixpkgs.nixlore.dev>
References: <186698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186698/commits/44a7c41b57a5d4f0208baba466f30d66c1e0008a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/geeqie/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/geeqie/default.nix b/pkgs/applications/graphics/geeqie/default.nix
index ba5237f21f34..ddc2b451b24c 100644
--- a/pkgs/applications/graphics/geeqie/default.nix
+++ b/pkgs/applications/graphics/geeqie/default.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation rec {
   pname = "geeqie";
-  version = "1.7.3";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "BestImageViewer";
