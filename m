From: "Giacomo" <giacomogiorgianni@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update
Date: Sun, 26 Jun 2022 21:41:59 +0000
Message-ID: <179257.patch.cd52b6d893c5@nixpkgs.nixlore.dev>
In-Reply-To: <179257@nixpkgs.nixlore.dev>
References: <179257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179257/commits/cd52b6d893c50f464d618a079e37253572fda102
X-GitHub-Login: mrbitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

delete mrbitt maintainers
---
 pkgs/applications/science/math/perseus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/math/perseus/default.nix b/pkgs/applications/science/math/perseus/default.nix
index 353d6691a9c9..5c1ed3e0a939 100644
--- a/pkgs/applications/science/math/perseus/default.nix
+++ b/pkgs/applications/science/math/perseus/default.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation {
     '';
     homepage = "http://people.maths.ox.ac.uk/nanda/perseus/index.html";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ erikryb mrbitt ];
+    maintainers = with lib.maintainers; [ erikryb ];
     platforms = lib.platforms.linux;
   };
 }
