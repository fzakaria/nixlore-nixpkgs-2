From: "Zaedus" <thezaedus@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] transmission: 3.0.0 -> 4.0.2
Date: Sun, 30 Apr 2023 02:11:21 +0000
Message-ID: <229036.patch.64bc9b86c2ef@nixpkgs.nixlore.dev>
In-Reply-To: <229036@nixpkgs.nixlore.dev>
References: <229036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229036/commits/64bc9b86c2efed1f39969a3a087a00e4a6fc344a
X-GitHub-Login: Zaedus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/transmission/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/p2p/transmission/default.nix b/pkgs/applications/networking/p2p/transmission/default.nix
index 403b0bc9e87c..f258b051d718 100644
--- a/pkgs/applications/networking/p2p/transmission/default.nix
+++ b/pkgs/applications/networking/p2p/transmission/default.nix
@@ -33,7 +33,7 @@
 }:
 
 let
-  version = "3.00";
+  version = "4.0.3";
 
 in stdenv.mkDerivation {
   pname = "transmission";
