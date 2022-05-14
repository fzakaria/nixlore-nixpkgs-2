From: "Yt" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] redpanda: darwin arm hash update
Date: Sat, 14 May 2022 02:26:13 +0000
Message-ID: <172964.patch.6d67dbf8a1dd@nixpkgs.nixlore.dev>
In-Reply-To: <172964@nixpkgs.nixlore.dev>
References: <172964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172964/commits/6d67dbf8a1dd27ba4b7d05d9465b83ec26bf6f6a
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Bobby Rong <rjl931189261@126.com>
---
 pkgs/servers/redpanda/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/servers/redpanda/default.nix b/pkgs/servers/redpanda/default.nix
index 16a9c66a8f19..c2060560c594 100644
--- a/pkgs/servers/redpanda/default.nix
+++ b/pkgs/servers/redpanda/default.nix
@@ -6,8 +6,7 @@ let
   arch = if stdenv.isAarch64 then "arm" else "amd";
   sha256s = {
     darwin.amd = "sha256-Yf4O7lVcf+nmb0wFTx7jLjUSmdAItoUfPlkhHveI9UY=";
-    # TODO if you have this aarch, feel free to submit a PR for the sha256
-    darwin.arm = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+    darwin.arm = "sha256-vKfFBheDZtvcbg0zbj3rqUEQczZvySuGuM3RopnDJG8=";
     linux.amd = "sha256:0vpxn7kcpqylk0nc74m6yxgwwf8ns8pyb6kxnmnmv2x58f8x4c8n";
     linux.arm = "sha256-1AQSB2V5zGivU0UinTST2kOydQf/bmLbpjdW0Yo4ptE=";
   };
