From: "FavoritoHJS" <69703458+FavoritoHJS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] licenses: add Fraunhofer FDK AAC Codec Library
Date: Sun, 01 Oct 2023 17:04:00 +0000
Message-ID: <258443.patch.e1111d6e7043@nixpkgs.nixlore.dev>
In-Reply-To: <258443@nixpkgs.nixlore.dev>
References: <258443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258443/commits/e1111d6e7043ba8b709e99585b6d70dbefc36bd9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This license is used by the Fraunhofer FDK codec, which is currently
mislicensed to Apache 2.0.

Of course, this can't be corrected without having the proper license
available in lib.licenses can't it??

Thanks @trofi for noticing this has an SPDX ID.

(cherry picked from commit 5d5c872bdffb0542662516aec96ae05d3762fbe1)
---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 8fc4e9574357..13341d9b86c1 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -455,6 +455,11 @@ in mkLicense lset) ({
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
