From: "Mike Dalrymple" <mike@mousedown.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] docs: added missing semicolon in example
Date: Mon, 12 Dec 2022 20:13:57 +0000
Message-ID: <205830.patch.495b71906c2b@nixpkgs.nixlore.dev>
In-Reply-To: <205830@nixpkgs.nixlore.dev>
References: <205830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205830/commits/495b71906c2b63e90ef7dbed334222c00c82738d
X-GitHub-Login: mousedownmike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/wireless.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/configuration/wireless.section.md b/nixos/doc/manual/configuration/wireless.section.md
index 6b223d843ac5..3299d2d7ecb8 100644
--- a/nixos/doc/manual/configuration/wireless.section.md
+++ b/nixos/doc/manual/configuration/wireless.section.md
@@ -50,7 +50,7 @@ networking.wireless.networks = {
   echelon = {
     pskRaw = "dca6d6ed41f4ab5a984c9f55f6f66d4efdc720ebf66959810f4329bb391c5435";
   };
-}
+};
 ```
 
 or you can use it to directly generate the `wpa_supplicant.conf`:
