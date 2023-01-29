From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] drone: add website
Date: Sun, 29 Jan 2023 21:21:09 +0000
Message-ID: <213447.patch.bd9007229472@nixpkgs.nixlore.dev>
In-Reply-To: <213447@nixpkgs.nixlore.dev>
References: <213447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213447/commits/bd9007229472cac18311a3e572278d501d15c717
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/continuous-integration/drone/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/continuous-integration/drone/default.nix b/pkgs/development/tools/continuous-integration/drone/default.nix
index 9e4dda547544..2d94d342b661 100644
--- a/pkgs/development/tools/continuous-integration/drone/default.nix
+++ b/pkgs/development/tools/continuous-integration/drone/default.nix
@@ -22,8 +22,9 @@ buildGoModule rec {
   doCheck = false;
 
   meta = with lib; {
+    description = "Continuous Integration platform built on container technology";
+    website = "https://github.com/harness/drone";
     maintainers = with maintainers; [ elohmeier vdemeester techknowlogick ];
     license = with licenses; if enableUnfree then unfreeRedistributable else asl20;
-    description = "Continuous Integration platform built on container technology";
   };
 }
