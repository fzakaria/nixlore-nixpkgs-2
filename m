From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] libpointmatcher: mark broken
Date: Mon, 30 May 2022 20:41:51 +0000
Message-ID: <175520.patch.b08d32af8b4e@nixpkgs.nixlore.dev>
In-Reply-To: <175520@nixpkgs.nixlore.dev>
References: <175520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175520/commits/b08d32af8b4e0bd7d3e9d598da3f9ac70f81c82b
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libpointmatcher/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/libpointmatcher/default.nix b/pkgs/development/libraries/libpointmatcher/default.nix
index 31fb5cb05ba7..f8b84b1de490 100644
--- a/pkgs/development/libraries/libpointmatcher/default.nix
+++ b/pkgs/development/libraries/libpointmatcher/default.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
+    broken = true;
     inherit (src.meta) homepage;
     description = "An \"Iterative Closest Point\" library for 2-D/3-D mapping in robotic";
     license = licenses.bsd3;
