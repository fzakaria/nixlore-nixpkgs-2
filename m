From: "Alexander Biehl" <alexbiehl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open62541: Allow building on any unix platform
Date: Mon, 22 May 2023 15:10:48 +0000
Message-ID: <233437.patch.e8718c8010d9@nixpkgs.nixlore.dev>
In-Reply-To: <233437@nixpkgs.nixlore.dev>
References: <233437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233437/commits/e8718c8010d924d79e8c80f6b97bec408d83e457
X-GitHub-Login: alexbiehl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/open62541/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/open62541/default.nix b/pkgs/development/libraries/open62541/default.nix
index d9c5e7804b88..2399ab529e43 100644
--- a/pkgs/development/libraries/open62541/default.nix
+++ b/pkgs/development/libraries/open62541/default.nix
@@ -156,6 +156,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.open62541.org";
     license = licenses.mpl20;
     maintainers = with maintainers; [ panicgh ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 })
