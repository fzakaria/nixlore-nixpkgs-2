From: "Etienne Bruines" <etienne@bruines.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nomad: nomad_1_4 -> nomad_1_5
Date: Thu, 29 Jun 2023 09:46:35 +0000
Message-ID: <240506.patch.22f853f6427f@nixpkgs.nixlore.dev>
In-Reply-To: <240506@nixpkgs.nixlore.dev>
References: <240506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240506/commits/22f853f6427f14542cbadca7b7bb15cf9c33ea73
X-GitHub-Login: EtienneBruines
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/nomad/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/nomad/default.nix b/pkgs/applications/networking/cluster/nomad/default.nix
index b31c776c88d6..46cbafff2ad9 100644
--- a/pkgs/applications/networking/cluster/nomad/default.nix
+++ b/pkgs/applications/networking/cluster/nomad/default.nix
@@ -51,7 +51,7 @@ rec {
   # Upstream partially documents used Go versions here
   # https://github.com/hashicorp/nomad/blob/master/contributing/golang.md
 
-  nomad = nomad_1_4;
+  nomad = nomad_1_5;
 
   nomad_1_2 = generic {
     buildGoModule = buildGo120Module;
