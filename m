From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] Update pkgs/applications/networking/insync/default.nix
Date: Thu, 29 Sep 2022 09:31:37 +0000
Message-ID: <193488.patch.09266ca37046@nixpkgs.nixlore.dev>
In-Reply-To: <193488@nixpkgs.nixlore.dev>
References: <193488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193488/commits/09266ca37046825ba4035ca90e011aea14883d7f
X-GitHub-Login: InLaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/insync/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/insync/default.nix b/pkgs/applications/networking/insync/default.nix
index 0e68c3b71810..feeb87ab3fe2 100644
--- a/pkgs/applications/networking/insync/default.nix
+++ b/pkgs/applications/networking/insync/default.nix
@@ -39,6 +39,7 @@ stdenv.mkDerivation rec {
 
      There is a 15-day free trial, and it is a paid application after that.
     '';
+    # download URL removed
     broken = true;
   };
 }
