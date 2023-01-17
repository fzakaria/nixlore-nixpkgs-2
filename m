From: "Yaya" <mak@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nextcloud24: 24.0.8 -> 24.0.9
Date: Tue, 17 Jan 2023 11:19:13 +0000
Message-ID: <211223.patch.ef5f4cfd2e9f@nixpkgs.nixlore.dev>
In-Reply-To: <211223@nixpkgs.nixlore.dev>
References: <211223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211223/commits/ef5f4cfd2e9ffddcd684a85e40dcfa79ff6fe758
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nextcloud.com/changelog/#latest24
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 23fd07d3ba00..a6ee4a11218b 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -50,8 +50,8 @@ in {
   '';
 
   nextcloud24 = generic {
-    version = "24.0.8";
-    sha256 = "a5c3a070516debba991355e6b737b261396b15b9f2cd939617611ab0bed99299";
+    version = "24.0.9";
+    sha256 = "580a3384c9c09aefb8e9b41553d21a6e20001799549dbd25b31dea211d97dd1e";
   };
 
   nextcloud25 = generic {
