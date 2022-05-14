From: "Yt" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] redpanda: linux arm hash update
Date: Sat, 14 May 2022 02:26:12 +0000
Message-ID: <172964.patch.44a2d9baa198@nixpkgs.nixlore.dev>
In-Reply-To: <172964@nixpkgs.nixlore.dev>
References: <172964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172964/commits/44a2d9baa1989d81193edf8fa0a365e6c0c2f219
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Bobby Rong <rjl931189261@126.com>
---
 pkgs/servers/redpanda/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/servers/redpanda/default.nix b/pkgs/servers/redpanda/default.nix
index 68225926207d..16a9c66a8f19 100644
--- a/pkgs/servers/redpanda/default.nix
+++ b/pkgs/servers/redpanda/default.nix
@@ -9,8 +9,7 @@ let
     # TODO if you have this aarch, feel free to submit a PR for the sha256
     darwin.arm = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
     linux.amd = "sha256:0vpxn7kcpqylk0nc74m6yxgwwf8ns8pyb6kxnmnmv2x58f8x4c8n";
-    # TODO if you have this aarch, feel free to submit a PR for the sha256
-    linux.arm = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+    linux.arm = "sha256-1AQSB2V5zGivU0UinTST2kOydQf/bmLbpjdW0Yo4ptE=";
   };
 in stdenv.mkDerivation rec {
   pname = "redpanda";
