From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] redpanda-server: mark broken
Date: Fri, 13 Oct 2023 11:43:05 +0000
Message-ID: <260872.patch.28182b2e88a0@nixpkgs.nixlore.dev>
In-Reply-To: <260872@nixpkgs.nixlore.dev>
References: <260872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260872/commits/28182b2e88a0cacb9ea5a00fbc42d3fc043a41fc
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/redpanda/server.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/redpanda/server.nix b/pkgs/servers/redpanda/server.nix
index fa86b5437c86..27e6343a42a2 100644
--- a/pkgs/servers/redpanda/server.nix
+++ b/pkgs/servers/redpanda/server.nix
@@ -109,6 +109,7 @@ llvmPackages_14.stdenv.mkDerivation rec {
   ];
 
   meta = with lib; {
+    broken = true;
     description = "Kafka-compatible streaming platform.";
     license = licenses.bsl11;
     longDescription = ''
