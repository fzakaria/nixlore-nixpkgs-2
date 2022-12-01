From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/database/vitess/default.nix
Date: Thu, 01 Dec 2022 10:46:33 +0000
Message-ID: <203905.patch.84fb8f93783c@nixpkgs.nixlore.dev>
In-Reply-To: <203905@nixpkgs.nixlore.dev>
References: <203905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203905/commits/84fb8f93783c3062de2cad9530af4233ee33c458
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/database/vitess/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/database/vitess/default.nix b/pkgs/development/tools/database/vitess/default.nix
index 15c7cb2384d4..58f87e3b12f8 100644
--- a/pkgs/development/tools/database/vitess/default.nix
+++ b/pkgs/development/tools/database/vitess/default.nix
@@ -21,7 +21,7 @@ buildGoModule rec {
   doCheck = false;
 
   meta = with lib; {
-    homepage = "http://vitess.io/";
+    homepage = "https://vitess.io/";
     changelog = "https://github.com/vitessio/vitess/releases/tag/v${version}";
     description = "A database clustering system for horizontal scaling of MySQL";
     license = licenses.asl20;
