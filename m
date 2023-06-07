From: "Manuel" <2084639+tennox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] Update pkgs/tools/misc/task-keeper/default.nix
Date: Wed, 07 Jun 2023 20:24:40 +0000
Message-ID: <236516.patch.81366f51d0e7@nixpkgs.nixlore.dev>
In-Reply-To: <236516@nixpkgs.nixlore.dev>
References: <236516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236516/commits/81366f51d0e7953936c0b790aa82ab7d5a02ae62
X-GitHub-Login: tennox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>
---
 pkgs/tools/misc/task-keeper/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/task-keeper/default.nix b/pkgs/tools/misc/task-keeper/default.nix
index fa4e9a1b1eba..17a346b13cc4 100644
--- a/pkgs/tools/misc/task-keeper/default.nix
+++ b/pkgs/tools/misc/task-keeper/default.nix
@@ -18,7 +18,7 @@ rustPlatform.buildRustPackage rec {
 
   meta = with lib; {
     homepage = "https://github.com/linux-china/task-keeper";
-    description = "A cli to manage tasks from different task runners or package managers";
+    description = "CLI to manage tasks from different task runners or package managers";
     license = licenses.asl20;
     maintainers = with maintainers; [ tennox ];
     mainProgram = "tk";
