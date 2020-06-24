From: "vulcoes" <alan.gr993@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] update meta.description
Date: Wed, 24 Jun 2020 17:59:33 +0000
Message-ID: <91428.patch.5b0e5c956ceb@nixpkgs.nixlore.dev>
In-Reply-To: <91428@nixpkgs.nixlore.dev>
References: <91428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91428/commits/5b0e5c956ceb4ef49793f0f66f5951eb48ad2ca2
X-GitHub-Login: vulcoes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ufetch-nixos/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/ufetch-nixos/default.nix b/pkgs/tools/misc/ufetch-nixos/default.nix
index 2ac7a58214c5..a66e2e4a1108 100644
--- a/pkgs/tools/misc/ufetch-nixos/default.nix
+++ b/pkgs/tools/misc/ufetch-nixos/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with stdenv.lib; {
-    description = "Tiny system info for Unix-like operating systems.";
+    description = "Tiny system info for NixOS";
     homepage = "https://gitlab.com/jschx/-/blob/master/ufetch-nixos";
     license = licenses.isc;
     platforms = platforms.all;
