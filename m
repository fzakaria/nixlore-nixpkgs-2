From: "Jakob Hagl" <jakob.hagl@hellothere.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unifi7: 7.2.92 -> 7.2.95
Date: Wed, 23 Nov 2022 06:27:53 +0000
Message-ID: <202473.patch.e98786ee5f06@nixpkgs.nixlore.dev>
In-Reply-To: <202473@nixpkgs.nixlore.dev>
References: <202473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202473/commits/e98786ee5f06fe061da50ec414bf1155b2a9278a
X-GitHub-Login: Jakobu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/unifi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/unifi/default.nix b/pkgs/servers/unifi/default.nix
index ed1fa03dae61..e8e92b57894b 100644
--- a/pkgs/servers/unifi/default.nix
+++ b/pkgs/servers/unifi/default.nix
@@ -66,7 +66,7 @@ in rec {
   };
 
   unifi7 = generic {
-    version = "7.2.92";
-    sha256 = "sha256-TB9fJAYnH09YSNAEdbMHsVJjil+ovBu8F/oVtxqhvIM=";
+    version = "7.2.95";
+    sha256 = "sha256-lZrOB8Xrl2/LvDJhtGsQ7Cn5YJ+/hnHuq8ODlOg3R6s=";
   };
 }
