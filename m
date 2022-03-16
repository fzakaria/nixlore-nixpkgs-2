From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] furnace: 0.5.6 -> dev66
Date: Wed, 16 Mar 2022 01:24:50 +0000
Message-ID: <164342.patch.5f38716260ad@nixpkgs.nixlore.dev>
In-Reply-To: <164342@nixpkgs.nixlore.dev>
References: <164342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164342/commits/5f38716260ad1496e8094b6b3263cb60327d52a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/furnace/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/furnace/default.nix b/pkgs/applications/audio/furnace/default.nix
index e7794175ac91..e201e066f42c 100644
--- a/pkgs/applications/audio/furnace/default.nix
+++ b/pkgs/applications/audio/furnace/default.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation rec {
   pname = "furnace";
-  version = "0.5.6";
+  version = "dev66";
 
   src = fetchFromGitHub {
     owner = "tildearrow";
