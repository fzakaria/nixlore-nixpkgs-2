From: "tricktron" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] colima: cleanup meta
Date: Wed, 29 Jun 2022 06:23:19 +0000
Message-ID: <179522.patch.5e2b4372ef8f@nixpkgs.nixlore.dev>
In-Reply-To: <179522@nixpkgs.nixlore.dev>
References: <179522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179522/commits/5e2b4372ef8fa74063d8720f0421ca08d097a85a
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/virtualization/colima/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
index e4815e63ed6d..f4c8eb6edc43 100644
--- a/pkgs/applications/virtualization/colima/default.nix
+++ b/pkgs/applications/virtualization/colima/default.nix
@@ -55,10 +55,9 @@ buildGoModule rec {
   };
 
   meta = with lib; {
-    description = "Container runtimes on MacOS (and Linux) with minimal setup";
+    description = "Container runtimes with minimal setup";
     homepage = "https://github.com/abiosoft/colima";
     license = licenses.mit;
-    mainProgram = "colima";
     platforms = [ "aarch64-linux" "aarch64-darwin" "x86_64-linux" "x86_64-darwin" ];
     maintainers = with maintainers; [ aaschmid tricktron ];
   };
