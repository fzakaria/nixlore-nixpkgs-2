From: "joaquinito2048" <joaquinito2048@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] BiglyBT: init at v2.8.0.0
Date: Sun, 11 Jul 2021 08:51:04 +0000
Message-ID: <129916.patch.869d80e251ac@nixpkgs.nixlore.dev>
In-Reply-To: <129916@nixpkgs.nixlore.dev>
References: <129916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129916/commits/869d80e251acbd32ffb902e5c28df8f008f6e09c
X-GitHub-Login: joaquinito2048
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/biglybt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/p2p/biglybt/default.nix b/pkgs/applications/networking/p2p/biglybt/default.nix
index cc88112b9e90..74369f713ed5 100644
--- a/pkgs/applications/networking/p2p/biglybt/default.nix
+++ b/pkgs/applications/networking/p2p/biglybt/default.nix
@@ -7,7 +7,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "BiglySoftware";
     repo = "BiglyBT";
-    rev = "v2.8.0.0"; 
+    rev = "4e1fff3f0dbe5a1065ac4661f865b01232357db6"; 
     sha256 = "c05b488fcc48e98a568813f82a39b1a596efababadc77ca443e7f7a1007252f5";
   };
 
