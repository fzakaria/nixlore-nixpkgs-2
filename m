From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.faiss: rm comment about windows
Date: Mon, 11 Apr 2022 00:01:25 +0000
Message-ID: <168197.patch.ad5e59c123e1@nixpkgs.nixlore.dev>
In-Reply-To: <168197@nixpkgs.nixlore.dev>
References: <168197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168197/commits/ad5e59c123e10f09d7fb9ae6895454dea6902eac
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/faiss/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/faiss/default.nix b/pkgs/development/libraries/science/math/faiss/default.nix
index 5175b9b60961..d62be5cce41c 100644
--- a/pkgs/development/libraries/science/math/faiss/default.nix
+++ b/pkgs/development/libraries/science/math/faiss/default.nix
@@ -117,7 +117,7 @@ stdenv.mkDerivation {
     description = "A library for efficient similarity search and clustering of dense vectors by Facebook Research";
     homepage = "https://github.com/facebookresearch/faiss";
     license = licenses.mit;
-    platforms = platforms.unix; # Never tested windows
+    platforms = platforms.unix;
     maintainers = with maintainers; [ SomeoneSerge ];
   };
 }
