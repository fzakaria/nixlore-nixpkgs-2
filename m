From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/misc/dsq/default.nix
Date: Wed, 27 Apr 2022 09:32:19 +0000
Message-ID: <170591.patch.e659d57c6607@nixpkgs.nixlore.dev>
In-Reply-To: <170591@nixpkgs.nixlore.dev>
References: <170591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170591/commits/e659d57c66074edfcbd0820d8a92fe1aa5d3d9b8
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/dsq/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/dsq/default.nix b/pkgs/tools/misc/dsq/default.nix
index 5448998a51b9..2fef722173b1 100644
--- a/pkgs/tools/misc/dsq/default.nix
+++ b/pkgs/tools/misc/dsq/default.nix
@@ -58,8 +58,7 @@ buildGoModule rec {
   };
 
   meta = with lib; {
-    description =
-      "Commandline tool for running SQL queries against JSON, CSV, Excel, Parquet, and more";
+    description = "Commandline tool for running SQL queries against JSON, CSV, Excel, Parquet, and more";
     homepage = "https://github.com/multiprocessio/dsq";
     license = licenses.asl20;
     maintainers = with maintainers; [ liff ];
