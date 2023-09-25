From: "FavoritoHJS" <69703458+FavoritoHJS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] licenses: add Fraunhofer FDK AAC Codec Library
Date: Mon, 25 Sep 2023 21:19:05 +0000
Message-ID: <257338.patch.5d5c872bdffb@nixpkgs.nixlore.dev>
In-Reply-To: <257338@nixpkgs.nixlore.dev>
References: <257338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257338/commits/5d5c872bdffb0542662516aec96ae05d3762fbe1
X-GitHub-Login: FavoritoHJS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This license is used by the Fraunhofer FDK codec, which is currently
mislicensed to Apache 2.0.

Of course, this can't be corrected without having the proper license
available in lib.licenses can't it??

Thanks @trofi for noticing this has an SPDX ID.
---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 0fd641085374..615a6b388153 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -481,6 +481,11 @@ in mkLicense lset) ({
     free = false;
   };
 
+  fraunhofer-fdk = {
+    fullName = "Fraunhofer FDK AAC Codec Library";
+    spdxId = "FDK-AAC";
+  };
+
   free = {
     fullName = "Unspecified free software license";
   };
