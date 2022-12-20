From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mimir: drop left-overs from last revert
Date: Tue, 20 Dec 2022 10:44:17 +0000
Message-ID: <206989.patch.0436ac55aa68@nixpkgs.nixlore.dev>
In-Reply-To: <206989@nixpkgs.nixlore.dev>
References: <206989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206989/commits/0436ac55aa6878eb3e071808b8695f87fbe1ae31
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/mimir/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/servers/monitoring/mimir/default.nix b/pkgs/servers/monitoring/mimir/default.nix
index 94ef2ad9179d..0c2b44c63a90 100644
--- a/pkgs/servers/monitoring/mimir/default.nix
+++ b/pkgs/servers/monitoring/mimir/default.nix
@@ -1,7 +1,4 @@
 { lib, buildGoModule, fetchFromGitHub, nixosTests }:
-let
-  pinData = lib.importJSON ./pin.json;
-in
 buildGoModule rec {
   pname = "mimir";
   version = "2.4.0";
