From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redpanda: mark broken
Date: Wed, 06 Sep 2023 00:37:31 +0000
Message-ID: <253549.patch.96190a820e3b@nixpkgs.nixlore.dev>
In-Reply-To: <253549@nixpkgs.nixlore.dev>
References: <253549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253549/commits/96190a820e3bcffe232cab462543f48654a3a71f
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/redpanda/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/redpanda/default.nix b/pkgs/servers/redpanda/default.nix
index 7aa78bb2c4890..a66b2bb114e47 100644
--- a/pkgs/servers/redpanda/default.nix
+++ b/pkgs/servers/redpanda/default.nix
@@ -43,6 +43,7 @@ buildGoModule rec {
   };
 
   meta = with lib; {
+    broken = true;
     description = "Redpanda client";
     homepage = "https://redpanda.com/";
     license = licenses.bsl11;
